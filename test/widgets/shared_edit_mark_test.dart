// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskenda/models/note_model.dart';
import 'package:taskenda/models/share_member.dart';
import 'package:taskenda/models/sharing.dart';
import 'package:taskenda/providers/auth_provider.dart';
import 'package:taskenda/providers/core_providers.dart';
import 'package:taskenda/providers/seen_edits_provider.dart';
import 'package:taskenda/widgets/shared/shared_edit_mark.dart';

import '../helpers/l10n.dart';

void main() {
  const bob = ShareMember(uid: 'bob', email: 'bob@example.com', name: 'Bob');
  final note = NoteModel(
    title: 'Spesa',
    updatedBy: 'bob',
    updatedAt: DateTime(2026, 12, 15, 10, 42),
    sharing: const Sharing(collaborators: [bob]),
  );

  Future<ProviderContainer> pump(WidgetTester tester, Widget child) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        currentUidProvider.overrideWithValue('alice'),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: testLocale,
          supportedLocales: testSupportedLocales,
          localizationsDelegates: testLocalizationsDelegates,
          home: Scaffold(body: child),
        ),
      ),
    );
    return container;
  }

  testWidgets('a dot until the edit of someone else is seen', (tester) async {
    final container = await pump(tester, SharedIcon(item: note, size: 16));
    expect(find.bySemanticsLabel('Condiviso, con modifiche nuove'), findsOne);

    container.read(seenEditsProvider.notifier).markSeen(note);
    await tester.pump();
    expect(find.bySemanticsLabel('Condiviso'), findsOne);
  });

  testWidgets('opening the item marks it as seen', (tester) async {
    final container = await pump(
      tester,
      MarkSharedSeen(item: note, child: const SizedBox()),
    );
    await tester.pump();
    expect(
      hasUnseenEdit(
        note,
        'alice',
        container.read(seenEditsProvider)[seenKey(note)],
      ),
      isFalse,
    );
  });

  testWidgets('the last modified line names who made the change', (
    tester,
  ) async {
    await pump(
      tester,
      Builder(
        builder: (context) => Text(lastModifiedText(context, note, 'alice')),
      ),
    );
    expect(find.textContaining('Ultima modifica di Bob'), findsOne);
  });
}
