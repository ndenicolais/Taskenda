// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.

import 'package:flutter/painting.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskenda/models/calendar_model.dart';
import 'package:taskenda/models/event_template.dart';
import 'package:taskenda/models/event_texture.dart';
import 'package:taskenda/providers/core_providers.dart';
import 'package:taskenda/providers/settings/event_templates_provider.dart';
import 'package:taskenda/providers/settings/preferences_backup.dart';

void main() {
  group('EventTemplate.applyTo', () {
    final timed = CalendarEventModel(
      startTime: DateTime(2026, 5, 10, 15, 0),
      endTime: DateTime(2026, 5, 10, 15, 0),
    );

    test('sets title, time on the same day, duration, place and color', () {
      final t = EventTemplate(
        name: 'Cena',
        startMinutes: 20 * 60 + 30,
        durationMinutes: 120,
        location: 'Da Mario',
        color: const Color(0xFF123456),
        texture: EventTexture.waves,
      );
      final e = t.applyTo(timed, timedAlertMinutes: 30);
      expect(e.title, 'Cena');
      expect(e.startTime, DateTime(2026, 5, 10, 20, 30));
      expect(e.endTime, DateTime(2026, 5, 10, 22, 30));
      expect(e.location, 'Da Mario');
      expect(e.color, const Color(0xFF123456));
      expect(e.texture, EventTexture.waves);
      expect(e.isAllDay, isFalse);
    });

    test('without a time keeps the event start', () {
      final e = EventTemplate(
        name: 'Partita',
        durationMinutes: 90,
      ).applyTo(timed, timedAlertMinutes: 30);
      expect(e.startTime, DateTime(2026, 5, 10, 15));
      expect(e.endTime, DateTime(2026, 5, 10, 16, 30));
    });

    test('all day, and back to timed with the default alert', () {
      final allDay = EventTemplate(
        name: 'Gita',
        isAllDay: true,
      ).applyTo(timed, timedAlertMinutes: 30);
      expect(allDay.isAllDay, isTrue);
      expect(allDay.startTime, DateTime(2026, 5, 10));
      expect(allDay.endTime, DateTime(2026, 5, 11));

      final back = EventTemplate(
        name: 'Riunione',
      ).applyTo(allDay, timedAlertMinutes: 30);
      expect(back.isAllDay, isFalse);
      expect(back.startTime, DateTime(2026, 5, 10, 9));
      expect(back.alertMinutesBefore, 30);
    });
  });

  test('JSON round trip skips invalid entries', () {
    final list = [
      EventTemplate(
        name: 'A',
        emoji: '⚽',
        startMinutes: 600,
        texture: EventTexture.grid,
      ),
      EventTemplate(name: 'B', isAllDay: true, location: 'Roma'),
    ];
    final raw = EventTemplate.listToJson(list);
    final back = EventTemplate.listFromJson(raw)!;
    expect(EventTemplate.listToJson(back), raw);
    expect(
      EventTemplate.listFromJson('[{"id":"x","name":""},{"name":"no id"}]'),
      isEmpty,
    );
    expect(EventTemplate.listFromJson('not json'), isNull);
  });

  group('eventTemplatesProvider', () {
    late SharedPreferences prefs;
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      prefs = await SharedPreferences.getInstance();
    });
    ProviderContainer newContainer() {
      final c = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      );
      addTearDown(c.dispose);
      return c;
    }

    test('defaults, edits persisted, reorder and reset', () {
      final c = newContainer();
      final notifier = c.read(eventTemplatesProvider.notifier);
      final defaults = c.read(eventTemplatesProvider);
      expect(defaults, isNotEmpty);

      notifier.save(EventTemplate(id: 'x', name: 'Calcetto'));
      notifier.remove(defaults.first.id);
      notifier.reorder(c.read(eventTemplatesProvider).length - 1, 0);
      expect(c.read(eventTemplatesProvider).first.name, 'Calcetto');

      final again = newContainer();
      expect(again.read(eventTemplatesProvider).first.name, 'Calcetto');
      expect(
        again
            .read(eventTemplatesProvider)
            .any((t) => t.id == defaults.first.id),
        isFalse,
      );

      again.read(eventTemplatesProvider.notifier).resetToDefaults();
      expect(
        again.read(eventTemplatesProvider).map((t) => t.id),
        defaults.map((t) => t.id),
      );
    });

    test('backed up and restored as a preference', () {
      final source = newContainer();
      source
          .read(eventTemplatesProvider.notifier)
          .save(EventTemplate(id: 'x', name: 'Padel'));
      final json = source.read(preferencesBackupProvider).export();
      expect(json['eventTemplates'], isA<String>());
      source.dispose();

      prefs.clear();
      final target = newContainer();
      target.read(preferencesBackupProvider).restore(json);
      expect(target.read(eventTemplatesProvider).last.name, 'Padel');
    });
  });
}
