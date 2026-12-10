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
import '../models/share_member.dart';
import '../models/sharing.dart';
import 'auth_provider.dart';
import 'calendar_provider.dart';
import 'notes_provider.dart';
import 'tasks_provider.dart';

/// The people the user already shares notes, tasks or events with (owner
/// or collaborator, never the user), most recently edited item first and
/// each once: offered in the collaborators sheet to add them with a tap.
final pastShareMembersProvider = Provider<List<ShareMember>>((ref) {
  final uid = ref.watch(currentUidProvider);
  return pastShareMembers([
    for (final n in ref.watch(notesProvider)) (n.updatedAt, n),
    for (final t in ref.watch(tasksProvider)) (t.updatedAt, t),
    for (final e in ref.watch(calendarProvider)) (e.updatedAt, e),
  ], uid);
});

/// The members of [items] other than [uid], with an email, each once,
/// ordered by the most recent item they are on.
List<ShareMember> pastShareMembers(
  List<(DateTime, Shareable<dynamic>)> items,
  String uid,
) {
  final sorted = [...items]..sort((a, b) => b.$1.compareTo(a.$1));
  final seen = <String>{};
  return [
    for (final (_, item) in sorted)
      for (final m in item.membersExcept(uid))
        if (m.email.isNotEmpty && seen.add(m.uid)) m,
  ];
}
