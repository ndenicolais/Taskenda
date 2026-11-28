// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_version.dart';
import '../../l10n/l10n.dart';
import '../../utils/backup_service.dart';
import '../../utils/ics_export_service.dart';
import '../../utils/ics_import_service.dart';
import '../../utils/notification_service.dart';
import '../auth_provider.dart';
import '../calendar_provider.dart';
import '../core_providers.dart';
import '../imported_calendars_provider.dart';
import '../labels_provider.dart';
import '../notes_provider.dart';
import '../reminders_actions.dart';
import '../shared_items.dart';
import '../sharing_provider.dart';
import '../tasks_provider.dart';
import 'backup_restore.dart';
import 'preferences_backup.dart';
import 'ui_provider.dart';

/// Data operations behind the Settings screen (JSON/ICS export and import,
/// clear), kept out of the UI so the screen only handles dialogs/SnackBars.
///
/// Import methods parse synchronously (throwing on malformed data before
/// any provider is touched) and return the persistence future; clear
/// methods also return it. Local state is updated immediately either way.
class DataActions {
  DataActions(this._ref);

  final Ref _ref;

  BackupRestorer get _restorer => _ref.read(backupRestorerProvider);

  // -- Backup file format ----------------------------------------------------

  /// Identifies Taskenda files, so a backup of another app is refused.
  static const backupAppId = 'taskenda';

  /// Bumped when the file layout changes incompatibly.
  static const backupSchemaVersion = 1;

  Map<String, dynamic> get _header => {
    'app': backupAppId,
    'schemaVersion': backupSchemaVersion,
    'appVersion': appVersion,
    'exportedAt': DateTime.now().toUtc().toIso8601String(),
  };

  /// Throws [BackupFileException] if [decoded] belongs to another app or
  /// to a newer, unknown layout. Files from older versions (no `app` or
  /// `schemaVersion`, just `version`) are accepted.
  static void _checkHeader(Map<String, dynamic> decoded) {
    final app = decoded['app'];
    if (app != null && app != backupAppId) {
      throw BackupFileException(currentL10n().settingsBackupWrongApp);
    }
    final schema = decoded['schemaVersion'];
    if (schema is int && schema > backupSchemaVersion) {
      throw BackupFileException(currentL10n().settingsBackupTooNew);
    }
  }

  // -- Export payloads -------------------------------------------------------

  // Notes shared by other users are theirs: not exported.
  List<Map<String, dynamic>> get _notes =>
      _ref.read(ownNotesProvider).map((n) => n.toJson()).toList();
  List<Map<String, dynamic>> get _tasks =>
      _ref.read(ownTasksProvider).map((t) => t.toJson()).toList();
  List<Map<String, dynamic>> get _taskLists =>
      _ref.read(taskListsProvider).map((l) => l.toJson()).toList();
  List<Map<String, dynamic>> get _calendar =>
      _ref.read(ownEventsProvider).map((e) => e.toJson()).toList();

  Map<String, dynamic> notesExport() => {..._header, 'notes': _notes};

  Map<String, dynamic> tasksExport() => {
    ..._header,
    'tasks': _tasks,
    'taskLists': _taskLists,
  };

  Map<String, dynamic> calendarExport() => {..._header, 'calendar': _calendar};

  List<String> get _labels =>
      _ref.read(labelsProvider).map((l) => l.name).toList();

  Map<String, dynamic> fullBackupExport() => {
    ..._header,
    'notes': _notes,
    'tasks': _tasks,
    'taskLists': _taskLists,
    'calendar': _calendar,
    'labels': _labels,
    'settings': _ref.read(preferencesBackupProvider).export(),
  };

  /// Sections of the automatic zip backup, one per file
  /// (see `BackupService.createBackup`).
  ({
    Map<String, dynamic> notes,
    Map<String, dynamic> tasks,
    Map<String, dynamic> calendar,
    Map<String, dynamic> labels,
    Map<String, dynamic> settings,
  })
  zipBackupSections() => (
    notes: {'notes': _notes},
    tasks: {'tasks': _tasks, 'taskLists': _taskLists},
    calendar: {'calendar': _calendar},
    labels: {'labels': _labels},
    settings: {'settings': _ref.read(preferencesBackupProvider).export()},
  );

  // -- JSON import -----------------------------------------------------------

  /// Only the given [keys] are read from [decoded], so e.g. importing a full
  /// backup file as "notes" replaces just the notes.
  Future<void> _import(Map<String, dynamic> decoded, List<String> keys) {
    _checkHeader(decoded);
    final data = FullBackupData.fromJson({
      for (final k in keys)
        if (decoded.containsKey(k)) k: decoded[k],
    });
    return restore(data);
  }

  Future<void> importNotes(Map<String, dynamic> decoded) =>
      _import(decoded, const ['notes']);

  Future<void> importTasks(Map<String, dynamic> decoded) =>
      _import(decoded, const ['tasks', 'taskLists']);

  Future<void> importCalendar(Map<String, dynamic> decoded) =>
      _import(decoded, const ['calendar']);

  /// Parses a full backup file without applying it; throws on malformed
  /// data or on a file of another app.
  FullBackupData parseFullBackup(Map<String, dynamic> decoded) {
    _checkHeader(decoded);
    return FullBackupData.fromJson(decoded);
  }

  /// Applies [data] (from a `.json` file or an automatic backup) after
  /// saving the current data as an automatic backup, so a wrong import can
  /// be undone from the backups list.
  Future<void> restore(FullBackupData data, {bool restoreSettings = false}) {
    _snapshotBeforeRestore();
    return _restorer.apply(data, restoreSettings: restoreSettings);
  }

  /// The sections are read synchronously, before [restore] replaces the
  /// state; the zip is written in the background (best effort: a failure
  /// doesn't block the restore).
  void _snapshotBeforeRestore() {
    if (kIsWeb) return; // BackupService needs dart:io / path_provider.
    final s = zipBackupSections();
    BackupService.createBackup(
      notesData: s.notes,
      tasksData: s.tasks,
      calendarData: s.calendar,
      labelsData: s.labels,
      settingsData: s.settings,
      namePrefix: BackupService.preRestorePrefix,
    ).ignore();
  }

  // -- ICS -------------------------------------------------------------------

  /// ICS content for the active events, or null if there are none.
  String? icsExport() {
    final events = _ref.read(activeEventsProvider);
    return events.isEmpty ? null : IcsExportService.generateIcs(events);
  }

  /// Events in [content] and the calendar's name, to confirm an import
  /// before running it (a file shared from another app).
  ({int count, String? name}) icsPreview(String content) => (
    count: IcsImportService.parse(content).events.length,
    name: IcsImportService.calendarName(content),
  );

  /// Adds the events found in [content] to the calendar. `count` is 0 when
  /// the file has no events (nothing is imported); `saved` completes when
  /// Firestore has persisted them; `approximated` counts the recurrences
  /// imported as the closest rule Taskenda supports.
  ({int count, int approximated, Future<void> saved}) importIcs(
    String content,
  ) {
    final parsed = IcsImportService.parse(
      content,
      defaultAlertMinutes: _ref.read(eventAlertOffsetProvider),
    );
    final events = parsed.events;
    if (events.isEmpty) {
      return (count: 0, approximated: 0, saved: Future.value());
    }
    // Its events go in an imported calendar (see [importedCalendarsProvider]),
    // the existing one of the same name if the file was imported before.
    final calendar = _ref
        .read(importedCalendarsProvider.notifier)
        .obtain(
          IcsImportService.calendarName(content) ??
              currentL10n().calendarsImportedDefaultName,
        );
    final saved = _ref
        .read(calendarProvider.notifier)
        .importEvents(events, calendarId: calendar.id);
    // The new events are already in the state: schedule their alerts.
    _ref.read(remindersActionsProvider).resync().ignore();
    return (
      count: events.length,
      approximated: parsed.approximated,
      saved: saved,
    );
  }

  // -- Clear -----------------------------------------------------------------

  Future<void> clearNotes() => _ref.read(notesProvider.notifier).clearAll();

  Future<void> clearTasks() => Future.wait([
    _ref.read(tasksProvider.notifier).clearAll(),
    _ref.read(taskListsProvider.notifier).clearAll(),
  ]).then((_) {});

  Future<void> clearCalendar() =>
      _ref.read(calendarProvider.notifier).clearAllEvents();

  Future<void> clearAll() =>
      Future.wait([clearNotes(), clearTasks(), clearCalendar()]).then((_) {});

  // -- Account deletion ------------------------------------------------------

  static const _userCollections = [
    'notes',
    'tasks',
    'task_lists',
    'calendar_events',
    'labels',
    'shared_note_prefs',
    'shared_task_prefs',
    'shared_event_prefs',
    'fcm_tokens',
    'settings',
    'crypto',
  ];

  /// Collections whose items can be shared with other users.
  static const _shareableCollections = ['notes', 'tasks', 'calendar_events'];

  /// Deletes every Firestore document of the signed-in user, including the
  /// `users/{uid}` document. Unlike [clearAll] it reads the collections from
  /// the server rather than from provider state, so documents not loaded
  /// locally are deleted too, and it fails offline instead of leaving data
  /// behind. The user also leaves the notes, tasks and events other users
  /// shared with them and is removed from the user directory and
  /// `public_keys`, so nobody can share with the deleted account any more.
  Future<void> wipeRemoteData() async {
    final uid = _ref.read(currentUidProvider);
    if (uid.isEmpty) throw StateError('No signed-in user');
    final db = _ref.read(firestoreProvider);
    final userDoc = db.collection('users').doc(uid);

    for (final collection in _shareableCollections) {
      final sharedWithMe = await _ref
          .read(sharedWithMeQueryProvider)(collection, uid)
          .get(const GetOptions(source: Source.server));
      for (var i = 0; i < sharedWithMe.docs.length; i += 500) {
        final batch = db.batch();
        for (final doc in sharedWithMe.docs.skip(i).take(500)) {
          batch.update(doc.reference, {
            'collaborators': FieldValue.arrayRemove([uid]),
            'collaboratorProfiles.$uid': FieldValue.delete(),
          });
        }
        await batch.commit();
      }
    }
    final me = _ref.read(currentShareMemberProvider);
    if (me != null) await _ref.read(userDirectoryProvider).unregister(me);
    await db.collection('public_keys').doc(uid).delete();

    final refs = <DocumentReference>[];
    for (final name in _userCollections) {
      final snap = await userDoc
          .collection(name)
          .get(const GetOptions(source: Source.server));
      refs.addAll(snap.docs.map((d) => d.reference));
    }
    refs.add(userDoc);

    // Committed one after the other: online, so nothing is queued.
    for (var i = 0; i < refs.length; i += 500) {
      final batch = db.batch();
      for (final r in refs.skip(i).take(500)) {
        batch.delete(r);
      }
      await batch.commit();
    }
  }

  /// Best-effort removal of what the account left on this device: scheduled
  /// reminders and automatic backups. Failures are ignored, as the account
  /// is already gone when this runs.
  Future<void> wipeLocalData() async {
    try {
      await NotificationService.instance.cancelAllNotifications();
    } catch (_) {}
    if (kIsWeb) return;
    try {
      for (final file in await BackupService.listBackups()) {
        await BackupService.deleteBackup(file.path);
      }
    } catch (_) {}
  }
}

final dataActionsProvider = Provider<DataActions>(DataActions.new);

/// A backup file that can't be imported; [message] is user-facing.
class BackupFileException implements Exception {
  const BackupFileException(this.message);

  final String message;

  @override
  String toString() => message;
}
