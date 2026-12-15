// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/calendar_model.dart';
import '../models/note_model.dart';
import '../models/sharing.dart';
import '../models/task_model.dart';
import 'auth_provider.dart';
import 'core_providers.dart';

/// The version of each shared item this device has shown the user, by
/// [seenKey], as a [contentMark]: a shared item changed by someone else
/// since then has an unseen edit ([hasUnseenEdit]), marked on its card
/// until it is opened. Stored per user in SharedPreferences (device-local:
/// a mark is cleared on the device where the item is opened).
class SeenEditsNotifier extends Notifier<Map<String, String>> {
  static String prefsKey(String uid) => 'seen_shared_edits_$uid';

  String _uid = '';

  @override
  Map<String, String> build() {
    _uid = ref.watch(currentUidProvider);
    if (_uid.isEmpty) return const {};
    final raw = ref.read(sharedPreferencesProvider).getString(prefsKey(_uid));
    if (raw == null) return const {};
    try {
      return Map<String, String>.from(jsonDecode(raw) as Map);
    } catch (_) {
      return const {};
    }
  }

  /// Records [item] as seen as it is now: its edit mark goes away.
  void markSeen(Shareable<dynamic> item) {
    if (_uid.isEmpty) return;
    final key = seenKey(item);
    final mark = contentMark(item);
    if (state[key] == mark) return;
    state = {...state, key: mark};
    ref
        .read(sharedPreferencesProvider)
        .setString(prefsKey(_uid), jsonEncode(state))
        .ignore();
  }
}

final seenEditsProvider =
    NotifierProvider<SeenEditsNotifier, Map<String, String>>(
      SeenEditsNotifier.new,
    );

/// The key of [item] in [seenEditsProvider]: its kind and id.
String seenKey(Shareable<dynamic> item) {
  final kind = switch (item) {
    NoteModel() => 'notes',
    TaskModel() => 'tasks',
    CalendarEventModel() => 'calendar_events',
    _ => item.runtimeType.toString(),
  };
  return '$kind/${item.id}';
}

/// A short fingerprint of [item]'s shared content (who changed it and when
/// aside): FNV-1a of its JSON, stable across runs and platforms.
String contentMark(Shareable<dynamic> item) {
  final json =
      item.sharedContentJson()
        ..remove('updatedAt')
        ..remove('updatedBy');
  var hash = 0x811c9dc5;
  for (final byte in utf8.encode(jsonEncode(json))) {
    hash ^= byte;
    // × 0x01000193 (2^24 + 0x193) modulo 2^32, without leaving the exact
    // integer range of the web.
    hash = (hash * 0x193 + ((hash & 0xff) << 24)) & 0xffffffff;
  }
  return hash.toRadixString(16);
}

/// True if [item] is shared, was last changed by someone other than [uid],
/// and this device hasn't shown that version yet ([seenMark], its entry in
/// [seenEditsProvider]).
bool hasUnseenEdit(Shareable<dynamic> item, String uid, String? seenMark) {
  final by = item.updatedBy;
  if (by == null || uid.isEmpty || by == uid) return false;
  if (!item.isShared && !item.isForeignTo(uid)) return false;
  return seenMark != contentMark(item);
}

/// The member of [item] who last changed it, if it is still one of them.
String? lastEditorName(Shareable<dynamic> item) {
  final by = item.updatedBy;
  if (by == null) return null;
  for (final m in [
    if (item.owner != null) item.owner!,
    ...item.collaborators,
  ]) {
    if (m.uid == by) return m.label;
  }
  return null;
}
