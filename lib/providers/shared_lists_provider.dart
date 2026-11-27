// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/calendar_model.dart';
import '../models/note_model.dart';
import '../models/sharing.dart';
import '../models/task_model.dart';
import 'auth_provider.dart';
import 'calendar_provider.dart';
import 'notes_provider.dart';
import 'tasks_provider.dart';

/// The shared items not in the trash (archived ones included), for the
/// Shared section: those shared with the user and those they share, in the
/// order of [compare].
List<T> _shared<T extends Shareable<T>>(
  List<T> items,
  String uid,
  int Function(T a, T b) compare,
) => [
  for (final i in items)
    if (i.deletedAt == null && (i.isForeignTo(uid) || i.isShared)) i,
]..sort(compare);

/// Undated tasks after the dated ones, each group by date (oldest first).
int compareSharedTasks(TaskModel a, TaskModel b) {
  final da = a.dueDate, db = b.dueDate;
  if (da == null && db == null) return a.createdAt.compareTo(b.createdAt);
  if (da == null) return 1;
  if (db == null) return -1;
  return da.compareTo(db);
}

/// Events by start, most recent date first.
int compareSharedEvents(CalendarEventModel a, CalendarEventModel b) =>
    b.startTime.compareTo(a.startTime);

/// Notes by last change (most recent first).
int compareSharedNotes(NoteModel a, NoteModel b) =>
    b.updatedAt.compareTo(a.updatedAt);

final sharedNotesProvider = Provider<List<NoteModel>>((ref) {
  return _shared(
    ref.watch(notesProvider),
    ref.watch(currentUidProvider),
    compareSharedNotes,
  );
});

final sharedTasksProvider = Provider<List<TaskModel>>((ref) {
  return _shared(
    ref.watch(tasksProvider),
    ref.watch(currentUidProvider),
    compareSharedTasks,
  );
});

final sharedEventsProvider = Provider<List<CalendarEventModel>>((ref) {
  return _shared(
    ref.watch(calendarProvider),
    ref.watch(currentUidProvider),
    compareSharedEvents,
  );
});
