import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taskenda/screens/note_editor/note_markdown_controller.dart';
import 'package:taskenda/utils/markdown_format.dart';

void main() {
  /// The characters of [text] that have [flag], as a string.
  String withFlag(String text, int flag) {
    final flags = markdownLiveFlags(text);
    return [
      for (var i = 0; i < text.length; i++)
        if (flags[i] & flag != 0) text[i],
    ].join();
  }

  group('markdownLiveFlags', () {
    test('bold, italic and strikethrough with their markers', () {
      const text = 'a **bold** _it_ *em* ~~gone~~ __b__';
      expect(withFlag(text, MdFlag.bold), 'boldb');
      expect(withFlag(text, MdFlag.italic), 'item');
      expect(withFlag(text, MdFlag.strike), 'gone');
      expect(withFlag(text, MdFlag.marker), '****__**~~~~____');
    });

    test('underscores inside words are not italic', () {
      const text = 'snake_case_name and https://x.com/a_b_c';
      expect(withFlag(text, MdFlag.italic), '');
      expect(withFlag(text, MdFlag.marker), '');
    });

    test('headings: level, prefix always hidden', () {
      const text = '# Big\n## Mid\n#### Small\n## ';
      expect(withFlag(text, MdFlag.h1), '# Big');
      expect(withFlag(text, MdFlag.h2), '## Mid## ');
      expect(withFlag(text, MdFlag.h3), '#### Small');
      expect(withFlag(text, MdFlag.marker), '# ## #### ## ');
    });

    test('links show their text, code is left alone', () {
      const text = 'see [site](https://a.b) and `**no**`';
      expect(withFlag(text, MdFlag.link), 'site');
      expect(withFlag(text, MdFlag.code), '**no**');
      expect(withFlag(text, MdFlag.bold), '');
      expect(withFlag(text, MdFlag.marker), '[](https://a.b)``');
    });

    test('bare URLs are links, without trailing punctuation', () {
      const text = 'go to https://x.com/a_b*c*d, or www.y.it. **https://z.io**';
      expect(
        withFlag(text, MdFlag.link),
        'https://x.com/a_b*c*dwww.y.ithttps://z.io',
      );
      expect(withFlag(text, MdFlag.italic), '');
      expect(withFlag(text, MdFlag.bold), 'https://z.io');
      expect(withFlag(text, MdFlag.marker), '****');
    });

    test('a URL inside a Markdown link or code is not a bare URL', () {
      const text = '[site](https://a.b) `https://c.d`';
      expect(withFlag(text, MdFlag.link), 'site');
    });

    test('quotes and ticked tasks', () {
      const text = '> said\n- [x] done\n- [ ] todo';
      expect(withFlag(text, MdFlag.quote), 'said');
      expect(withFlag(text, MdFlag.done), 'done');
      expect(withFlag(text, MdFlag.marker), '> ');
    });
  });

  group('editor text and Markdown', () {
    test('list prefixes become glyphs and back', () {
      const md = '- [ ] a\n- [x] b\n* c\n  - d\n1. e\n---\n**f**';
      const shown = '☐ a\n☑ b\n• c\n  • d\n1. e\n---\n**f**';
      expect(markdownToEditorText(md), shown);
      expect(
        editorTextToMarkdown(shown),
        '- [ ] a\n- [x] b\n- c\n  - d\n1. e\n---\n**f**',
      );
    });

    test('boxes: flags, and a tap on the box ticks it', () {
      final c = NoteMarkdownController(markdown: '- [ ] a\n- [x] b');
      addTearDown(c.dispose);
      expect(withFlag(c.text, MdFlag.box), '☐☑');
      expect(withFlag(c.text, MdFlag.done), 'b');
      expect(c.toggleBoxAt(3), isFalse);
      expect(c.toggleBoxAt(1), isTrue);
      expect(c.markdown, '- [x] a\n- [x] b');
      expect(c.selection.baseOffset, 2);
    });

    test('the formatting bar edits as Markdown', () {
      final c = NoteMarkdownController(markdown: 'a\nb');
      addTearDown(c.dispose);
      c.selection = const TextSelection.collapsed(offset: 3);
      c.editAsMarkdown((v) => toggleLineFormat(v, LineFormat.checkbox));
      expect(c.text, 'a\n☐ b');
      expect(c.markdown, 'a\n- [ ] b');
      expect(c.selection.baseOffset, 5);
    });
  });

  group('cursor', () {
    test('steps over hidden syntax in one move', () {
      const text = '**bold** x';
      expect(snapNoteCursor(text, 6, 7), 8);
      expect(snapNoteCursor(text, 8, 7), 6);
      expect(snapNoteCursor(text, 5, 6), 6);
    });

    test('never before a prefix; left from it goes up a line', () {
      const text = 'top\n## Title\n• item';
      expect(snapNoteCursor(text, 0, 4), 7);
      expect(snapNoteCursor(text, 7, 6), 3);
      expect(snapNoteCursor(text, 20, 13), 15);
    });

    test('the controller snaps and remembers the requested offset', () {
      final c = NoteMarkdownController(markdown: '## T');
      addTearDown(c.dispose);
      c.selection = const TextSelection.collapsed(offset: 0);
      expect(c.selection.baseOffset, 3);
      expect(c.requestedOffset, 0);
    });
  });

  group('noteLiveEdit', () {
    TextEditingValue v(String text, int caret) => TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: caret),
    );
    void expectValue(TextEditingValue got, String text, int caret) {
      expect(got.text, text);
      expect(got.selection.baseOffset, caret);
    }

    test('backspace on hidden syntax deletes the visible character', () {
      expectValue(
        noteLiveEdit(v('**bold**', 8), v('**bold*', 7)),
        '**bol**',
        7,
      );
      expectValue(noteLiveEdit(v('**b** x', 5), v('**b* x', 4)), ' x', 0);
    });

    test('forward delete on hidden syntax', () {
      expectValue(noteLiveEdit(v('a**bc**', 1), v('a*bc**', 1)), 'a**c**', 1);
    });

    test('backspace after a prefix removes it', () {
      expectValue(noteLiveEdit(v('## Title', 3), v('##Title', 2)), 'Title', 0);
      expectValue(noteLiveEdit(v('x\n• a', 4), v('x\n•a', 3)), 'x\na', 2);
      expectValue(noteLiveEdit(v('2. a', 3), v('2.a', 2)), 'a', 0);
    });

    test('Enter continues a list and ends it on an empty item', () {
      expectValue(noteLiveEdit(v('☐ a', 3), v('☐ a\n', 4)), '☐ a\n☐ ', 6);
      expectValue(noteLiveEdit(v('☑ a', 3), v('☑ a\n', 4)), '☑ a\n☐ ', 6);
      expectValue(noteLiveEdit(v('2. a', 4), v('2. a\n', 5)), '2. a\n3. ', 8);
      expectValue(
        noteLiveEdit(v('  • a', 5), v('  • a\n', 6)),
        '  • a\n  • ',
        10,
      );
      expectValue(noteLiveEdit(v('a\n• ', 4), v('a\n• \n', 5)), 'a\n', 2);
      expectValue(noteLiveEdit(v('## T', 4), v('## T\n', 5)), '## T\n', 5);
    });

    test('a typed Markdown list prefix becomes its glyph', () {
      expectValue(noteLiveEdit(v('-', 1), v('- ', 2)), '• ', 2);
      expectValue(noteLiveEdit(v('• [ ]', 5), v('• [ ] ', 6)), '☐ ', 2);
    });

    test('plain typing is left alone', () {
      expectValue(noteLiveEdit(v('ab', 2), v('abc', 3)), 'abc', 3);
    });
  });

  test('noteLinkAt finds Markdown links and bare URLs', () {
    expect(noteLinkAt('see [site](https://a.b) x', 6), 'https://a.b');
    expect(noteLinkAt('go www.x.it', 5), 'https://www.x.it');
    expect(noteLinkAt('go www.x.it', 1), isNull);
  });

  testWidgets('markers stay hidden while editing', (tester) async {
    final controller = NoteMarkdownController(markdown: '**a**\n**b**');
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Material(
          child: TextField(controller: controller, maxLines: null),
        ),
      ),
    );
    await tester.tap(find.byType(TextField));
    await tester.pump();
    final span = controller.buildTextSpan(
      context: tester.element(find.byType(TextField)),
      withComposing: false,
    );
    final markers = span.children!.cast<TextSpan>().where(
      (s) => s.text == '**',
    );
    expect(markers, hasLength(4));
    expect(markers.every((s) => s.style?.color == Colors.transparent), isTrue);
  });
}
