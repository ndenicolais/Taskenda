// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'package:flutter/painting.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/calendar_model.dart';
import '../models/imported_calendar.dart';
import 'calendar_provider.dart';
import 'core_providers.dart';
import 'reminders_actions.dart';

const _kImportedCalendarsKey = 'imported_calendars';

/// The calendars imported from ICS files, in import order, saved as JSON in
/// SharedPreferences and synced with the account as a preference
/// (`importedCalendars`). A hidden calendar sends no alerts: they are
/// rescheduled whenever the hidden ones change (here or from the account).
class ImportedCalendarsNotifier extends Notifier<List<ImportedCalendar>> {
  @override
  List<ImportedCalendar> build() {
    final raw = ref
        .watch(sharedPreferencesProvider)
        .getString(_kImportedCalendarsKey);
    return List.unmodifiable(
      (raw == null ? null : ImportedCalendar.listFromJson(raw)) ?? const [],
    );
  }

  void _set(List<ImportedCalendar> calendars) {
    Set<String> hidden(List<ImportedCalendar> list) => {
      for (final c in list)
        if (!c.visible) c.id,
    };
    final before = hidden(state);
    state = List.unmodifiable(calendars);
    final after = hidden(state);
    if (before.length != after.length || !before.containsAll(after)) {
      ref.read(remindersActionsProvider).resync().ignore();
    }
    ref
        .read(sharedPreferencesProvider)
        .setString(
          _kImportedCalendarsKey,
          ImportedCalendar.listToJson(calendars),
        );
  }

  /// The calendar imported under [name] (case-insensitive, even if renamed
  /// since), so importing the same file again adds to it; a new, visible
  /// one if there is none.
  ImportedCalendar obtain(String name) {
    final key = name.trim().toLowerCase();
    for (final c in state) {
      if (c.sourceName.trim().toLowerCase() == key) return c;
    }
    final created = ImportedCalendar(
      id: const Uuid().v4(),
      name: name.trim(),
      importedAt: DateTime.now(),
    );
    _set([...state, created]);
    return created;
  }

  /// Renames the calendar; an empty [name] changes nothing.
  void rename(String id, String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    _set([for (final c in state) c.id == id ? c.copyWith(name: trimmed) : c]);
  }

  /// Colors the calendar's events that have no color of their own; null
  /// goes back to the automatic colors.
  void setColor(String id, Color? color) => _set([
    for (final c in state)
      if (c.id == id)
        c.copyWith(color: color, clearColor: color == null)
      else
        c,
  ]);

  void setVisible(String id, bool visible) => _set([
    for (final c in state) c.id == id ? c.copyWith(visible: visible) : c,
  ]);

  /// Removes the calendar from the list and permanently deletes its events.
  Future<void> remove(String id) {
    _set([
      for (final c in state)
        if (c.id != id) c,
    ]);
    final deleted = ref
        .read(calendarProvider.notifier)
        .deleteCalendarEvents(id);
    // The events are already out of the state: cancel their alerts.
    ref.read(remindersActionsProvider).resync().ignore();
    return deleted;
  }

  /// Applies calendars read from a backup or from the account; an invalid
  /// value is ignored, the same value changes nothing.
  void restoreJson(String raw) {
    final calendars = ImportedCalendar.listFromJson(raw);
    if (calendars == null) return;
    if (ImportedCalendar.listToJson(calendars) ==
        ImportedCalendar.listToJson(state)) {
      return;
    }
    _set(calendars);
  }
}

final importedCalendarsProvider =
    NotifierProvider<ImportedCalendarsNotifier, List<ImportedCalendar>>(
      ImportedCalendarsNotifier.new,
    );

/// The color of each imported calendar that has one, by id.
final calendarColorsProvider = Provider<Map<String, Color>>((ref) {
  return {
    for (final c in ref.watch(importedCalendarsProvider))
      if (c.color case final color?) c.id: color,
  };
});

/// [event] as the calendar views show it: a copy carrying the color of its
/// imported calendar ([colors], from [calendarColorsProvider]), or [event]
/// itself when the calendar has none.
CalendarEventModel withCalendarColor(
  CalendarEventModel event,
  Map<String, Color> colors,
) {
  final color = colors[event.calendarId];
  if (color == null || event.calendarColor == color) return event;
  return event.copyWith()..calendarColor = color;
}

/// The ids of the imported calendars hidden from the calendar views.
final hiddenCalendarIdsProvider = Provider<Set<String>>((ref) {
  return {
    for (final c in ref.watch(importedCalendarsProvider))
      if (!c.visible) c.id,
  };
});
