// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../utils/link_utils.dart';

/// Formatting of one character of a note's editor text, as bit flags
/// (see [markdownLiveFlags]).
abstract final class MdFlag {
  static const bold = 1;
  static const italic = 2;
  static const strike = 4;
  static const code = 8;
  static const link = 16;

  /// Markdown syntax (`**`, `_`, `## `, `](url)`…): always hidden, still in
  /// the text.
  static const marker = 32;
  static const h1 = 64;
  static const h2 = 128;

  /// Headings of level 3 to 6.
  static const h3 = 256;
  static const quote = 512;

  /// The text of a ticked task line (`☑ …`).
  static const done = 1024;

  /// The box of a task line (`☐` / `☑`), tapped to tick it.
  static const box = 2048;
}

// ─── Editor text ⇄ Markdown ─────────────────────────────────────────────────
//
// The note is stored as Markdown. The editor shows the same text with its
// inline syntax hidden (see [NoteMarkdownController.buildTextSpan]) and the
// list prefixes as glyphs: `- [ ] ` → `☐ `, `- [x] ` → `☑ `, `- ` → `• `.

const _boxOpen = '☐';
const _boxDone = '☑';
const _bullet = '•';

final _mdTaskOpen = RegExp(r'^(\s*)[-*+•] \[ \] ');
final _mdTaskDone = RegExp(r'^(\s*)[-*+•] \[[xX]\] ');
final _mdBullet = RegExp(r'^(\s*)[-*+] ');
final _shownList = RegExp('^(\\s*)([$_boxOpen$_boxDone$_bullet]) ');

/// The prefix of a line in the editor text: heading and quote syntax
/// (hidden), boxes, bullets and numbers (shown).
final _editorPrefix = RegExp(
  '^(\\s*)(#{1,6} |> |[$_boxOpen$_boxDone$_bullet] |\\d+[.)] )',
);

/// Rewrites the prefix of a line: (length of the old prefix, indent
/// included; new prefix), or null to keep it.
typedef _Rewrite = (int, String)? Function(String line);

(int, String)? _toShown(String line) {
  for (final (pattern, glyph) in [
    (_mdTaskOpen, _boxOpen),
    (_mdTaskDone, _boxDone),
    (_mdBullet, _bullet),
  ]) {
    final m = pattern.firstMatch(line);
    if (m != null) return (m.end, '${m[1]}$glyph ');
  }
  return null;
}

(int, String)? _toMarkdown(String line) {
  final m = _shownList.firstMatch(line);
  if (m == null) return null;
  final prefix = switch (m[2]) {
    _boxOpen => '- [ ] ',
    _boxDone => '- [x] ',
    _ => '- ',
  };
  return (m.end, '${m[1]}$prefix');
}

/// [text] with each line's prefix rewritten by [rewrite], and a function
/// mapping an offset of [text] to the same place in the result (an offset
/// inside a rewritten prefix goes to its end).
(String, int Function(int)) _rewriteLines(String text, _Rewrite rewrite) {
  final out = StringBuffer();
  // (old line start, old prefix end, new line start, new prefix end)
  final changes = <(int, int, int, int)>[];
  final lines = text.split('\n');
  var oldPos = 0, newPos = 0;
  for (var i = 0; i < lines.length; i++) {
    final line = lines[i];
    final r = rewrite(line);
    if (r != null && line.substring(0, r.$1) != r.$2) {
      final (oldLen, prefix) = r;
      changes.add((oldPos, oldPos + oldLen, newPos, newPos + prefix.length));
      out
        ..write(prefix)
        ..write(line.substring(oldLen));
      newPos += prefix.length + line.length - oldLen;
    } else {
      out.write(line);
      newPos += line.length;
    }
    if (i < lines.length - 1) {
      out.write('\n');
      newPos++;
    }
    oldPos += line.length + 1;
  }
  int map(int offset) {
    for (final (oldStart, oldEnd, newStart, newEnd) in changes.reversed) {
      if (oldStart > offset) continue;
      if (offset >= oldEnd) return offset + newEnd - oldEnd;
      return offset == oldStart ? newStart : newEnd;
    }
    return offset;
  }

  return (out.toString(), map);
}

TextEditingValue _rewriteValue(TextEditingValue value, _Rewrite rewrite) {
  final (text, map) = _rewriteLines(value.text, rewrite);
  if (text == value.text) return value;
  final sel = value.selection;
  final len = value.text.length;
  return TextEditingValue(
    text: text,
    selection:
        sel.isValid && sel.start <= len && sel.end <= len
            ? TextSelection(
              baseOffset: map(sel.baseOffset),
              extentOffset: map(sel.extentOffset),
            )
            : TextSelection.collapsed(offset: text.length),
  );
}

/// The editor text of a note stored as [markdown] (list prefixes as glyphs).
String markdownToEditorText(String markdown) =>
    _rewriteLines(markdown, _toShown).$1;

/// The Markdown stored for the editor text [text].
String editorTextToMarkdown(String text) => _rewriteLines(text, _toMarkdown).$1;

// ─── Formatting flags ───────────────────────────────────────────────────────

final _prefix = RegExp(
  '^(\\s*)(#{1,6} |[-*+] \\[[ xX]\\] |[$_boxOpen$_boxDone] |> )?',
);
final _code = RegExp(r'`([^`\n]+)`');
final _link = RegExp(r'\[([^\]\n]+)\]\(([^)\s]+)\)');

/// A bare URL typed or pasted in the text (`https://…`, `www.…`), without
/// the trailing punctuation that usually ends the sentence.
final _bareUrl = RegExp(
  r'''(?<![\w@/])(?:https?://|www\.)[^\s<>()\[\]]+(?<![.,;:!?'"*_~])''',
  caseSensitive: false,
);
final _inline = <(RegExp, int)>[
  (RegExp(r'\*\*(?=\S)(.+?)(?<=\S)\*\*'), MdFlag.bold),
  (RegExp(r'__(?=\S)(.+?)(?<=\S)__'), MdFlag.bold),
  (RegExp(r'~~(?=\S)(.+?)(?<=\S)~~'), MdFlag.strike),
  (RegExp(r'(?<![*\w])\*(?=[^\s*])(.+?)(?<=[^\s*])\*(?![*\w])'), MdFlag.italic),
  (RegExp(r'(?<![_\w])_(?=[^\s_])(.+?)(?<=[^\s_])_(?![_\w])'), MdFlag.italic),
];

/// The [MdFlag]s of every character of the editor [text]: headings, quotes
/// and task lines per line; code, links, bold, italic and strikethrough
/// inside a line, with their syntax marked as [MdFlag.marker]. Nothing
/// inside inline code is formatted further.
Uint16List markdownLiveFlags(String text) {
  final flags = Uint16List(text.length);
  var lineStart = 0;
  while (lineStart <= text.length) {
    var lineEnd = text.indexOf('\n', lineStart);
    if (lineEnd < 0) lineEnd = text.length;
    _flagLine(text.substring(lineStart, lineEnd), flags, lineStart);
    lineStart = lineEnd + 1;
  }
  return flags;
}

void _flagLine(String line, Uint16List flags, int offset) {
  void mark(int start, int end, int flag) {
    for (var i = start; i < end; i++) {
      flags[offset + i] |= flag;
    }
  }

  final prefix = _prefix.firstMatch(line)!;
  final syntax = prefix.group(2);
  final contentStart = prefix.end;
  if (syntax != null && syntax.startsWith('#')) {
    final level = syntax.length - 1;
    mark(
      0,
      line.length,
      level == 1
          ? MdFlag.h1
          : level == 2
          ? MdFlag.h2
          : MdFlag.h3,
    );
    mark(prefix.start + prefix.group(1)!.length, contentStart, MdFlag.marker);
  } else if (syntax == '> ') {
    mark(contentStart, line.length, MdFlag.quote);
    mark(prefix.start + prefix.group(1)!.length, contentStart, MdFlag.marker);
  } else if (syntax == '$_boxOpen ' || syntax == '$_boxDone ') {
    mark(contentStart - 2, contentStart - 1, MdFlag.box);
    if (syntax == '$_boxDone ') mark(contentStart, line.length, MdFlag.done);
  } else if (syntax != null && !syntax.contains('[ ]')) {
    // A ticked Markdown task: the box stays, the text is struck through.
    mark(contentStart, line.length, MdFlag.done);
  }

  // Inline code first: its text is left as written.
  final codeRanges = <(int, int)>[];
  for (final m in _code.allMatches(line, contentStart)) {
    codeRanges.add((m.start, m.end));
    mark(m.start, m.start + 1, MdFlag.marker);
    mark(m.start + 1, m.end - 1, MdFlag.code);
    mark(m.end - 1, m.end, MdFlag.marker);
  }
  bool inCode(int start, int end) =>
      codeRanges.any((r) => start < r.$2 && end > r.$1);

  for (final m in _link.allMatches(line, contentStart)) {
    if (inCode(m.start, m.end)) continue;
    final textEnd = m.start + 1 + m.group(1)!.length;
    mark(m.start, m.start + 1, MdFlag.marker);
    mark(m.start + 1, textEnd, MdFlag.link);
    mark(textEnd, m.end, MdFlag.marker);
  }

  // Bare URLs, outside code and `[text](url)` links: styled as links too,
  // and their `_`/`*` are not emphasis.
  final urlRanges = <(int, int)>[];
  for (final m in _bareUrl.allMatches(line, contentStart)) {
    if (inCode(m.start, m.end)) continue;
    var taken = false;
    for (var i = m.start; i < m.end && !taken; i++) {
      taken = flags[offset + i] & (MdFlag.link | MdFlag.marker) != 0;
    }
    if (taken) continue;
    urlRanges.add((m.start, m.end));
    mark(m.start, m.end, MdFlag.link);
  }
  bool inUrl(int i) => urlRanges.any((r) => i >= r.$1 && i < r.$2);

  for (final (pattern, flag) in _inline) {
    for (final m in pattern.allMatches(line, contentStart)) {
      if (inCode(m.start, m.end)) continue;
      final width = (m.end - m.start - m.group(1)!.length) ~/ 2;
      // Its markers already belong to another format (`***`, a link).
      if (flags[offset + m.start] & MdFlag.marker != 0 ||
          flags[offset + m.end - 1] & MdFlag.marker != 0 ||
          inUrl(m.start) ||
          inUrl(m.end - 1)) {
        continue;
      }
      mark(m.start, m.start + width, MdFlag.marker);
      mark(m.start + width, m.end - width, flag);
      mark(m.end - width, m.end, MdFlag.marker);
    }
  }
}

// ─── Editing rules ──────────────────────────────────────────────────────────

int _lineStartOf(String text, int offset) =>
    offset <= 0 ? 0 : text.lastIndexOf('\n', offset - 1) + 1;

int _lineEndOf(String text, int offset) {
  final end = text.indexOf('\n', offset);
  return end < 0 ? text.length : end;
}

/// The prefix of the line starting at [lineStart]: (indent end, prefix
/// end, prefix without indent), or null when it has none.
(int, int, String)? _prefixAt(String text, int lineStart) {
  final line = text.substring(lineStart, _lineEndOf(text, lineStart));
  final m = _editorPrefix.firstMatch(line);
  if (m == null) return null;
  return (lineStart + m[1]!.length, lineStart + m.end, m[2]!);
}

/// Where a cursor moved from [from] to [to] in the editor [text] lands:
/// never inside hidden syntax nor before a line's prefix (heading, quote,
/// box, bullet, number), so each arrow press moves over one visible
/// character. Moving left from the start of a prefixed line goes to the end
/// of the line above.
int snapNoteCursor(String text, int from, int to, [Uint16List? flags]) {
  if (to < 0 || to > text.length) return to;
  final lineStart = _lineStartOf(text, to);
  final prefix = _prefixAt(text, lineStart);
  if (prefix != null && to < prefix.$2) {
    if (from == prefix.$2 && to < from && lineStart > 0) return lineStart - 1;
    return prefix.$2;
  }
  flags ??= markdownLiveFlags(text);
  bool hidden(int i) => flags![i] & MdFlag.marker != 0;
  if (to > 0 && to < text.length && hidden(to - 1) && hidden(to)) {
    var start = to, end = to;
    while (start > 0 && hidden(start - 1)) {
      start--;
    }
    while (end < text.length && hidden(end)) {
      end++;
    }
    return to >= from ? end : start;
  }
  return to;
}

/// The edit [next] of the editor text [old], adjusted so the hidden syntax
/// behaves as if it were not there:
/// - deleting only hidden syntax deletes the visible character next to it
///   instead (with the syntax around it, when it was the last one);
/// - backspace at the start of a prefixed line removes the prefix (the
///   heading, quote, box, bullet or number);
/// - Enter on a list line starts the next item (box, bullet, next number);
///   on an empty item it ends the list;
/// - a Markdown list prefix typed at the start of a line (`- `, `* `,
///   `- [ ] `) becomes its glyph.
TextEditingValue noteLiveEdit(TextEditingValue old, TextEditingValue next) {
  final a = old.text, b = next.text;
  if (a == b) return next;
  final sel = old.selection;
  final collapsed =
      sel.isValid && sel.isCollapsed && sel.baseOffset <= a.length;

  // The changed range: [start, a.length - suffix) became [start, b.length - suffix).
  var start = 0;
  final maxPrefix = math.min(a.length, b.length);
  while (start < maxPrefix && a.codeUnitAt(start) == b.codeUnitAt(start)) {
    start++;
  }
  var suffix = 0;
  while (suffix < a.length - start &&
      suffix < b.length - start &&
      a.codeUnitAt(a.length - 1 - suffix) ==
          b.codeUnitAt(b.length - 1 - suffix)) {
    suffix++;
  }
  var removedEnd = a.length - suffix;
  var inserted = b.substring(start, b.length - suffix);
  final caret = collapsed ? sel.baseOffset : -1;
  // Repeated characters (`**`) make the diff ambiguous: when the edit fits
  // a plain delete or insert at the cursor, take that one.
  final n = a.length - b.length;
  final nextCaret = next.selection.isValid ? next.selection.baseOffset : -1;
  if (collapsed && n > 0) {
    if (nextCaret == caret - n &&
        caret - n >= 0 &&
        b == a.replaceRange(caret - n, caret, '')) {
      (start, removedEnd, inserted) = (caret - n, caret, '');
    } else if (nextCaret == caret &&
        caret + n <= a.length &&
        b == a.replaceRange(caret, caret + n, '')) {
      (start, removedEnd, inserted) = (caret, caret + n, '');
    }
  } else if (collapsed && n < 0 && caret - n <= b.length) {
    final typed = b.substring(caret, caret - n);
    if (b == a.replaceRange(caret, caret, typed)) {
      (start, removedEnd, inserted) = (caret, caret, typed);
    }
  }

  TextEditingValue result(String text, int offset) => TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: offset),
  );

  if (collapsed && inserted.isEmpty && removedEnd > start) {
    final backspace = caret == removedEnd;
    final forward = caret == start;
    if (backspace || forward) {
      // Backspace right after a line's prefix: the prefix goes.
      final prefix = _prefixAt(a, _lineStartOf(a, start));
      if (backspace &&
          prefix != null &&
          start >= prefix.$1 &&
          removedEnd == prefix.$2) {
        return result(a.replaceRange(prefix.$1, prefix.$2, ''), prefix.$1);
      }
      final flags = markdownLiveFlags(a);
      bool hidden(int i) => flags[i] & MdFlag.marker != 0;
      var onlyHidden = true;
      for (var i = start; i < removedEnd && onlyHidden; i++) {
        onlyHidden = hidden(i);
      }
      if (onlyHidden) {
        var i = backspace ? start - 1 : removedEnd;
        while (i >= 0 && i < a.length && hidden(i)) {
          i += backspace ? -1 : 1;
        }
        if (i < 0 || i >= a.length) return old;
        var from = i, to = i + 1;
        // The last visible character between two markers: the empty
        // formatting goes with it.
        if (from > 0 && hidden(from - 1) && to < a.length && hidden(to)) {
          while (from > 0 && hidden(from - 1)) {
            from--;
          }
          while (to < a.length && hidden(to)) {
            to++;
          }
        }
        final text = a.replaceRange(from, to, '');
        final offset =
            backspace
                ? (to <= caret ? caret - (to - from) : from)
                : (from >= caret ? caret : from);
        return result(text, offset);
      }
    }
  }

  if (collapsed && inserted == '\n' && removedEnd == start && caret == start) {
    final lineStart = _lineStartOf(a, start);
    final prefix = _prefixAt(a, lineStart);
    if (prefix != null && !prefix.$3.startsWith('#') && prefix.$3 != '> ') {
      final (indentEnd, prefixEnd, syntax) = prefix;
      final lineEnd = _lineEndOf(a, start);
      if (prefixEnd == lineEnd) {
        // Enter on an empty item ends the list.
        return result(a.replaceRange(lineStart, prefixEnd, ''), lineStart);
      }
      final number = int.tryParse(syntax.substring(0, syntax.length - 2));
      final nextPrefix = switch (syntax[0]) {
        _boxOpen || _boxDone => '$_boxOpen ',
        _bullet => '$_bullet ',
        _ => '${(number ?? 0) + 1}${syntax[syntax.length - 2]} ',
      };
      final insert = '\n${a.substring(lineStart, indentEnd)}$nextPrefix';
      return result(
        a.replaceRange(start, start, insert),
        start + insert.length,
      );
    }
  }

  return _rewriteValue(next, _toShown);
}

/// Runs [noteLiveEdit] on what the user types in the note content.
class NoteLiveFormatter extends TextInputFormatter {
  const NoteLiveFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) => noteLiveEdit(oldValue, newValue);
}

/// The web link at [offset] of the editor [text] (`[text](url)` or a bare
/// URL), ready to open; null when there is none.
String? noteLinkAt(String text, int offset) {
  if (offset < 0 || offset > text.length) return null;
  final lineStart = _lineStartOf(text, offset);
  final line = text.substring(lineStart, _lineEndOf(text, offset));
  final at = offset - lineStart;
  for (final m in _link.allMatches(line)) {
    if (at > m.start && at < m.end) return normalizeUrl(m[2]!);
  }
  for (final m in _bareUrl.allMatches(line)) {
    if (at >= m.start && at <= m.end) return normalizeUrl(m[0]!);
  }
  return null;
}

/// Color of a link in a note whose text is [textColor]: a blue that reads
/// on the note's background, dark on light notes and light on dark ones.
Color noteLinkColor(Color textColor) =>
    textColor.computeLuminance() > 0.4
        ? const Color(0xFF8AB4F8)
        : const Color(0xFF1A73E8);

// ─── Controller ─────────────────────────────────────────────────────────────

/// [old] with its text replaced by [text], a version of it changed by
/// someone else: the cursor (and selection) stays on the same text — before
/// the changed part it doesn't move, after it it follows the text.
TextEditingValue keepCursorOn(TextEditingValue old, String text) {
  final prev = old.text;
  if (prev == text) return old;
  var pre = 0;
  final maxPre = math.min(prev.length, text.length);
  while (pre < maxPre && prev.codeUnitAt(pre) == text.codeUnitAt(pre)) {
    pre++;
  }
  var suf = 0;
  final maxSuf = math.min(prev.length, text.length) - pre;
  while (suf < maxSuf &&
      prev.codeUnitAt(prev.length - 1 - suf) ==
          text.codeUnitAt(text.length - 1 - suf)) {
    suf++;
  }
  int move(int offset) {
    if (offset <= pre) return offset;
    if (offset >= prev.length - suf) return offset + text.length - prev.length;
    // Inside the changed part: as far from its start, within it.
    return math.min(offset, text.length - suf);
  }

  final sel = old.selection;
  return TextEditingValue(
    text: text,
    selection:
        sel.isValid
            ? TextSelection(
              baseOffset: move(sel.baseOffset),
              extentOffset: move(sel.extentOffset),
              affinity: sel.affinity,
            )
            : TextSelection.collapsed(offset: text.length),
  );
}

/// Controller of a note's content that shows the text already formatted
/// (bold, italic, strikethrough, headings, quotes, code, links, task boxes,
/// bullets) and never its Markdown syntax: the syntax stays in the text but
/// is hidden, and the cursor steps over it ([snapNoteCursor]). The note is
/// read and written as Markdown through [markdown]; pair the field with
/// [NoteLiveFormatter] so deleting and Enter treat the hidden syntax right.
class NoteMarkdownController extends TextEditingController {
  NoteMarkdownController({String markdown = ''})
    : super(text: markdownToEditorText(markdown));

  /// The content as stored.
  String get markdown => editorTextToMarkdown(text);

  /// Replaces the content (undo, redo), keeping the cursor where it fits.
  set markdown(String value) {
    final shown = markdownToEditorText(value);
    final sel = selection;
    super.value = TextEditingValue(
      text: shown,
      selection:
          sel.isValid
              ? TextSelection(
                baseOffset: math.min(sel.baseOffset, shown.length),
                extentOffset: math.min(sel.extentOffset, shown.length),
              )
              : TextSelection.collapsed(offset: shown.length),
    );
  }

  /// Replaces the content with a version merged with someone else's edits,
  /// keeping the cursor on the same text (see [keepCursorOn]).
  void replaceMarkdown(String value) =>
      super.value = keepCursorOn(super.value, markdownToEditorText(value));

  /// Where the last cursor move was asked to go, before [snapNoteCursor]
  /// moved it: a tap on a box lands there (see [toggleBoxAt]).
  int? get requestedOffset => _requestedOffset;
  int? _requestedOffset;

  @override
  set value(TextEditingValue next) {
    final prev = super.value;
    final sel = next.selection;
    if (next.text == prev.text &&
        sel.isValid &&
        sel.isCollapsed &&
        sel.baseOffset <= next.text.length) {
      _requestedOffset = sel.baseOffset;
      final from =
          prev.selection.isValid ? prev.selection.extentOffset : sel.baseOffset;
      final snapped = snapNoteCursor(next.text, from, sel.baseOffset);
      if (snapped != sel.baseOffset) {
        next = next.copyWith(
          selection: TextSelection.collapsed(
            offset: snapped,
            affinity: sel.affinity,
          ),
        );
      }
    }
    super.value = next;
  }

  /// Applies [edit], written for the Markdown text (the formatting bar),
  /// to the content: the selection is carried over both ways.
  void editAsMarkdown(TextEditingValue Function(TextEditingValue) edit) {
    final markdownValue = _rewriteValue(value, _toMarkdown);
    super.value = _rewriteValue(edit(markdownValue), _toShown);
  }

  /// Ticks or unticks the box of a task line when [offset] (where a tap
  /// landed) is on the box itself. Returns whether it did.
  bool toggleBoxAt(int offset) {
    final t = text;
    if (offset < 0 || offset > t.length) return false;
    final lineStart = _lineStartOf(t, offset);
    final prefix = _prefixAt(t, lineStart);
    if (prefix == null) return false;
    final glyph = prefix.$3[0];
    if (glyph != _boxOpen && glyph != _boxDone) return false;
    final box = prefix.$1;
    if (offset != box && offset != box + 1) return false;
    super.value = TextEditingValue(
      text: t.replaceRange(
        box,
        box + 1,
        glyph == _boxOpen ? _boxDone : _boxOpen,
      ),
      selection: TextSelection.collapsed(offset: prefix.$2),
    );
    return true;
  }

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final base = style ?? const TextStyle();
    final text = this.text;
    if (text.isEmpty) return TextSpan(style: base, text: text);

    final flags = markdownLiveFlags(text);
    final composing =
        withComposing && value.isComposingRangeValid ? value.composing : null;

    final children = <TextSpan>[];
    var runStart = 0;
    int keyAt(int i) {
      var key = flags[i];
      if (composing != null && i >= composing.start && i < composing.end) {
        key |= 1 << 15;
      }
      return key;
    }

    var runKey = keyAt(0);
    for (var i = 1; i <= text.length; i++) {
      final key = i < text.length ? keyAt(i) : -1;
      if (key == runKey) continue;
      children.add(
        TextSpan(
          text: text.substring(runStart, i),
          style: _styleFor(runKey, base),
        ),
      );
      runStart = i;
      runKey = key;
    }
    return TextSpan(style: base, children: children);
  }

  TextStyle _styleFor(int key, TextStyle base) {
    final color = base.color ?? Colors.black;
    final size = base.fontSize ?? 16;
    var s = base;
    if (key & MdFlag.h1 != 0) {
      s = s.copyWith(fontSize: size * 1.6, fontWeight: FontWeight.bold);
    } else if (key & MdFlag.h2 != 0) {
      s = s.copyWith(fontSize: size * 1.35, fontWeight: FontWeight.bold);
    } else if (key & MdFlag.h3 != 0) {
      s = s.copyWith(fontSize: size * 1.2, fontWeight: FontWeight.bold);
    }
    if (key & MdFlag.bold != 0) s = s.copyWith(fontWeight: FontWeight.bold);
    if (key & (MdFlag.italic | MdFlag.quote) != 0) {
      s = s.copyWith(fontStyle: FontStyle.italic);
    }
    if (key & (MdFlag.quote | MdFlag.done) != 0) {
      s = s.copyWith(color: color.withAlpha(170));
    }
    if (key & MdFlag.box != 0) s = s.copyWith(fontSize: size * 1.2);
    if (key & MdFlag.link != 0) s = s.copyWith(color: noteLinkColor(color));
    if (key & MdFlag.code != 0) {
      s = s.copyWith(
        fontFamily: 'monospace',
        backgroundColor: color.withAlpha(25),
      );
    }
    final decorations = [
      if (key & (MdFlag.strike | MdFlag.done) != 0) TextDecoration.lineThrough,
      if (key & MdFlag.link != 0) TextDecoration.underline,
      if (key & (1 << 15) != 0) TextDecoration.underline,
    ];
    if (decorations.isNotEmpty) {
      s = s.copyWith(
        decoration: TextDecoration.combine(decorations),
        decorationColor: s.color,
      );
    }
    if (key & MdFlag.marker != 0) {
      // Hidden: still in the text (the cursor steps over it).
      s = s.copyWith(
        color: Colors.transparent,
        fontSize: 0.1,
        letterSpacing: 0,
        decoration: TextDecoration.none,
        backgroundColor: Colors.transparent,
      );
    }
    return s;
  }
}
