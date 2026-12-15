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
import 'package:flutter_test/flutter_test.dart';
import 'package:taskenda/models/note_model.dart';
import 'package:taskenda/screens/note_editor/note_markdown_controller.dart';
import 'package:taskenda/utils/note_merge.dart';

void main() {
  group('mergeText', () {
    test('one side changed: its version', () {
      expect(mergeText('a', 'b', 'a'), 'b');
      expect(mergeText('a', 'a', 'b'), 'b');
      expect(mergeText('a', 'b', 'b'), 'b');
    });

    test('different lines: both edits kept', () {
      expect(
        mergeText('uno\ndue\ntre', 'UNO\ndue\ntre', 'uno\ndue\nTRE'),
        'UNO\ndue\nTRE',
      );
    });

    test('lines added at the end and at the start', () {
      expect(
        mergeText('uno\ndue', 'zero\nuno\ndue', 'uno\ndue\ntre'),
        'zero\nuno\ndue\ntre',
      );
    });

    test('different words of the same line: both edits kept', () {
      expect(
        mergeText(
          'compra pane e latte',
          'compra pane fresco e latte',
          'compra pane e latte intero',
        ),
        'compra pane fresco e latte intero',
      );
    });

    test('a line deleted by one side, another edited by the other', () {
      expect(
        mergeText('uno\ndue\ntre', 'uno\ntre', 'uno\ndue\ntre!'),
        'uno\ntre!',
      );
    });

    test('same words changed by both: both versions kept, nothing lost', () {
      final merged = mergeText('ciao', 'ciao mondo', 'ciao a tutti');
      expect(merged, 'ciao mondo\nciao a tutti');
    });

    test('same edit on both sides: applied once', () {
      expect(mergeText('a\nb', 'a\nb\nc', 'a\nb\nc'), 'a\nb\nc');
    });
  });

  group('mergeChecklist', () {
    ChecklistItem item(String id, String text, {bool checked = false}) =>
        ChecklistItem(id: id, text: text, isChecked: checked);
    List<String> describe(List<ChecklistItem> items) => [
      for (final i in items) '${i.id}:${i.text}:${i.isChecked}',
    ];

    test('items added by both sides are all kept', () {
      final base = [item('1', 'pane')];
      final merged = mergeChecklist(
        base,
        [...base, item('2', 'latte')],
        [...base, item('3', 'uova')],
      );
      expect(merged.map((i) => i.id), containsAll(['1', '2', '3']));
      expect(merged.first.id, '1');
    });

    test('tick from one side, text edit from the other', () {
      final merged = mergeChecklist(
        [item('1', 'pane')],
        [item('1', 'pane', checked: true)],
        [item('1', 'pane integrale')],
      );
      expect(describe(merged), ['1:pane integrale:true']);
    });

    test('removed by one side and unchanged by the other: removed', () {
      final merged = mergeChecklist(
        [item('1', 'pane'), item('2', 'latte')],
        [item('1', 'pane')],
        [item('1', 'pane', checked: true), item('2', 'latte')],
      );
      expect(describe(merged), ['1:pane:true']);
    });

    test('removed by one side but changed by the other: kept', () {
      final merged = mergeChecklist(
        [item('1', 'pane')],
        const [],
        [item('1', 'pane', checked: true)],
      );
      expect(describe(merged), ['1:pane:true']);
    });

    test('a reorder on one side is kept', () {
      final base = [item('1', 'a'), item('2', 'b')];
      final merged = mergeChecklist(base, base, [
        item('2', 'b'),
        item('1', 'a'),
      ]);
      expect(merged.map((i) => i.id), ['2', '1']);
    });
  });

  group('mergeNote', () {
    final created = DateTime(2026, 12, 1);
    NoteModel note({
      String title = 'Spesa',
      String content = 'pane',
      bool pinned = false,
      Color? color,
    }) => NoteModel(
      id: 'n1',
      title: title,
      content: content,
      isPinned: pinned,
      style: NoteStyle(backgroundColor: color),
      createdAt: created,
      updatedAt: created,
    );

    test('text and other fields of both sides are kept', () {
      final base = note();
      final merged = mergeNote(
        base: base,
        mine: note(content: 'pane\nlatte', pinned: true),
        theirs: note(title: 'Spesa sabato', color: const Color(0xFFFFCC00)),
      );
      expect(merged.title, 'Spesa sabato');
      expect(merged.content, 'pane\nlatte');
      expect(merged.isPinned, isTrue);
      expect(merged.style.backgroundColor, const Color(0xFFFFCC00));
    });

    test('noteDiffers ignores the edit time', () {
      final a = note();
      final b = note()..updatedAt = DateTime(2027);
      expect(noteDiffers(a, b), isFalse);
      expect(noteDiffers(a, note(content: 'latte')), isTrue);
    });
  });

  group('withEdgesOf', () {
    test('keeps the whitespace being typed around the text', () {
      expect(withEdgesOf('a\nb', 'a\n'), 'a\nb\n');
      expect(withEdgesOf('ab', '  a '), '  ab ');
      expect(withEdgesOf('x', '  '), 'x');
      expect(withEdgesOf('', ' '), ' ');
    });
  });

  group('keepCursorOn', () {
    TextEditingValue at(String text, int cursor) => TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: cursor),
    );

    test('a change after the cursor leaves it in place', () {
      final v = keepCursorOn(at('ciao mondo', 4), 'ciao mondo!');
      expect(v.selection.baseOffset, 4);
    });

    test('a change before the cursor moves it with the text', () {
      final v = keepCursorOn(at('ciao mondo', 10), 'ehi, ciao mondo');
      expect(v.selection.baseOffset, 15);
    });
  });
}
