// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taskenda/models/calendar_model.dart';
import 'package:taskenda/models/imported_calendar.dart';
import 'package:taskenda/providers/imported_calendars_provider.dart';
import 'package:taskenda/theme/app_colors.dart';

void main() {
  test('ImportedCalendar list round-trips and skips invalid entries', () {
    final c = ImportedCalendar(
      id: 'a',
      name: 'Motordule',
      visible: false,
      importedAt: DateTime(2026, 11, 28),
    );
    final restored =
        ImportedCalendar.listFromJson(
          ImportedCalendar.listToJson([c]).replaceFirst('[', '[{"name":1},'),
        )!;
    expect(restored, hasLength(1));
    expect(restored.single.id, 'a');
    expect(restored.single.name, 'Motordule');
    expect(restored.single.visible, isFalse);
    expect(ImportedCalendar.listFromJson('not json'), isNull);
  });

  test('a renamed calendar keeps the name it was imported under', () {
    final c = ImportedCalendar(
      id: 'a',
      name: 'Motordule',
      importedAt: DateTime(2026),
    ).copyWith(name: 'MotoGP');
    final restored =
        ImportedCalendar.listFromJson(ImportedCalendar.listToJson([c]))!.single;
    expect(restored.name, 'MotoGP');
    expect(restored.sourceName, 'Motordule');
  });

  test('CalendarEventModel keeps calendarId through JSON and copyWith', () {
    final e = CalendarEventModel(
      title: 'GP',
      startTime: DateTime(2026, 3, 1),
      endTime: DateTime(2026, 3, 1, 2),
      calendarId: 'cal1',
    );
    expect(CalendarEventModel.fromJson(e.toJson()).calendarId, 'cal1');
    expect(e.copyWith(title: 'x').calendarId, 'cal1');
    final own = CalendarEventModel(
      startTime: DateTime(2026),
      endTime: DateTime(2026),
    );
    expect(own.toJson().containsKey('calendarId'), isFalse);
  });

  test('calendar color round-trips and colors only uncolored events', () {
    final swatch = AppColors.noteSwatchesLight[2];
    final c = ImportedCalendar(
      id: 'cal',
      name: 'Motordule',
      importedAt: DateTime(2026),
    ).copyWith(color: swatch);
    final restored =
        ImportedCalendar.listFromJson(ImportedCalendar.listToJson([c]))!.single;
    expect(restored.color, swatch);
    expect(restored.copyWith(clearColor: true).color, isNull);

    final e = CalendarEventModel(
      startTime: DateTime(2026),
      endTime: DateTime(2026),
      calendarId: 'cal',
    );
    final shown = withCalendarColor(e, {'cal': swatch});
    expect(shown.calendarColor, swatch);
    expect(shown.toJson().containsKey('calendarColor'), isFalse);
    expect(shown.toJson().containsKey('color'), isFalse);
    expect(withCalendarColor(e, const <String, Color>{}), same(e));
  });
}
