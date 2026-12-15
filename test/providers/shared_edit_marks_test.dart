// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskenda/models/task_model.dart';
import 'package:taskenda/providers/core_providers.dart';
import 'package:taskenda/providers/seen_edits_provider.dart';
import 'package:taskenda/providers/shared_items.dart';
import 'package:taskenda/providers/tasks_provider.dart';
import '../helpers/test_container.dart';

void main() {
  late FakeFirebaseFirestore firestore;
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    firestore = FakeFirebaseFirestore();
    await firestore.doc('user_directory/bob@example.com').set({
      'uid': 'bob',
      'email': 'bob@example.com',
      'name': 'Bob',
    });
  });

  /// [uid]'s view, loaded like after a sign-in. The fake Firestore doesn't
  /// stream collection-group changes: Alice's collections stand in.
  Future<ProviderContainer> signIn(String uid) async {
    final c = createTestContainer(
      firestore,
      uid: uid,
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        sharedWithMeQueryProvider.overrideWithValue(
          (collection, uid) => firestore
              .collection('users/alice/$collection')
              .where('collaborators', arrayContains: uid),
        ),
      ],
    );
    c.read(tasksProvider);
    await c.read(tasksProvider.notifier).initialLoad;
    return c;
  }

  Future<TaskModel> sharedTask(ProviderContainer alice) async {
    final task = TaskModel(title: 'Spesa');
    await alice.read(tasksProvider.notifier).addTask(task);
    await alice
        .read(tasksProvider.notifier)
        .addCollaborator(task.id, 'bob@example.com');
    return task;
  }

  bool unseen(ProviderContainer c, String uid) {
    final task = c.read(tasksProvider).single;
    return hasUnseenEdit(task, uid, c.read(seenEditsProvider)[seenKey(task)]);
  }

  test(
    'a shared change records who made it, a personal one does not',
    () async {
      final alice = await signIn('alice');
      final task = await sharedTask(alice);
      final bob = await signIn('bob');

      await bob.read(tasksProvider.notifier).toggleComplete(task.id);
      var data =
          (await firestore.doc('users/alice/tasks/${task.id}').get()).data()!;
      expect(data['updatedBy'], 'bob');

      // Alice stars it: hers only, Bob stays the last to change it.
      final alice2 = await signIn('alice');
      await alice2.read(tasksProvider.notifier).toggleSpecial(task.id);
      data =
          (await firestore.doc('users/alice/tasks/${task.id}').get()).data()!;
      expect(data['updatedBy'], 'bob');
      expect(lastEditorName(alice2.read(tasksProvider).single), 'Bob');
    },
  );

  test('the edit is unseen for the others until opened', () async {
    final alice = await signIn('alice');
    final task = await sharedTask(alice);
    final bob = await signIn('bob');
    await bob
        .read(tasksProvider.notifier)
        .updateTask(bob.read(tasksProvider).single.copyWith(title: 'Spesa!'));

    expect(unseen(bob, 'bob'), isFalse, reason: 'his own edit');

    final alice2 = await signIn('alice');
    expect(unseen(alice2, 'alice'), isTrue);

    alice2
        .read(seenEditsProvider.notifier)
        .markSeen(alice2.read(tasksProvider).single);
    expect(unseen(alice2, 'alice'), isFalse);

    // Remembered on this device.
    final alice3 = await signIn('alice');
    expect(unseen(alice3, 'alice'), isFalse);

    // A new edit by Bob is unseen again.
    final bob2 = await signIn('bob');
    await bob2.read(tasksProvider.notifier).toggleComplete(task.id);
    final alice4 = await signIn('alice');
    expect(unseen(alice4, 'alice'), isTrue);
  });

  test('an item not shared never has a mark', () {
    final task = TaskModel(title: 'Mia', updatedBy: 'bob');
    expect(hasUnseenEdit(task, 'alice', null), isFalse);
  });
}
