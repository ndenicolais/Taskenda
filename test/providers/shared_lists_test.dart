// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.

import 'package:flutter_test/flutter_test.dart';
import 'package:taskenda/models/calendar_model.dart';
import 'package:taskenda/models/note_model.dart';
import 'package:taskenda/models/task_model.dart';
import 'package:taskenda/providers/shared_lists_provider.dart';

void main() {
  test('events by start, most recent first', () {
    CalendarEventModel at(int day) => CalendarEventModel(
      title: '$day',
      startTime: DateTime(2026, 1, day),
      endTime: DateTime(2026, 1, day),
    );
    final sorted = [at(9), at(2), at(5)]..sort(compareSharedEvents);
    expect(sorted.map((e) => e.title), ['9', '5', '2']);
  });

  test('tasks by due date, undated last by creation', () {
    TaskModel task(String title, {DateTime? due, required int created}) =>
        TaskModel(
          title: title,
          dueDate: due,
          createdAt: DateTime(2026, 1, created),
        );
    final sorted = [
      task('none2', created: 2),
      task('late', due: DateTime(2026, 3, 1), created: 1),
      task('none1', created: 1),
      task('soon', due: DateTime(2026, 2, 1), created: 5),
    ]..sort(compareSharedTasks);
    expect(sorted.map((t) => t.title), ['soon', 'late', 'none1', 'none2']);
  });

  test('notes by last change, most recent first', () {
    NoteModel note(String title, int day) =>
        NoteModel(title: title, updatedAt: DateTime(2026, 1, day));
    final sorted = [note('old', 1), note('new', 9)]..sort(compareSharedNotes);
    expect(sorted.map((n) => n.title), ['new', 'old']);
  });
}
