// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.

import 'package:flutter_test/flutter_test.dart';
import 'package:taskenda/models/calendar_model.dart';
import 'package:taskenda/utils/recurrence.dart';

void main() {
  final original = CalendarEventModel(
    id: 'orig',
    title: 'Palestra',
    location: 'Via Roma 1',
    startTime: DateTime(2026, 12, 1, 18, 30),
    endTime: DateTime(2026, 12, 1, 20),
    isPinned: true,
    isArchived: true,
    recurrence: RecurrenceType.weekly,
    recurrenceExceptions: [DateTime(2026, 12, 8)],
    alertMinutesBefore: 15,
    tags: ['sport'],
    calendarId: 'imported',
    createdAt: DateTime(2026, 1, 1),
  );

  test('duplicate is a new own event with the same details', () {
    final copy = original.duplicate();
    expect(copy.id, isNot(original.id));
    expect(copy.title, 'Palestra');
    expect(copy.location, 'Via Roma 1');
    expect(copy.startTime, original.startTime);
    expect(copy.endTime, original.endTime);
    expect(copy.recurrence, RecurrenceType.weekly);
    expect(copy.alertMinutesBefore, 15);
    expect(copy.tags, ['sport']);
    expect(copy.isPinned, isFalse);
    expect(copy.isArchived, isFalse);
    expect(copy.recurrenceExceptions, isEmpty);
    expect(copy.calendarId, isNull);
    expect(copy.createdAt.isAfter(original.createdAt), isTrue);
  });

  test('duplicate of an occurrence starts on that day', () {
    final copy = original.duplicate(occurrence: DateTime(2026, 12, 15));
    expect(copy.startTime, DateTime(2026, 12, 15, 18, 30));
    expect(copy.endTime, DateTime(2026, 12, 15, 20));
  });
}
