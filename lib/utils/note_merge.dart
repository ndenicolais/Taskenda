// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'dart:convert';

import '../models/note_model.dart';

/// Three-way merge of a note edited at the same time by two people (or on
/// two devices): [base] is the version both started from, [mine] the local
/// one, [theirs] the one saved meanwhile by someone else. Every change of
/// either side is kept; see [mergeText] and [mergeChecklist] for what
/// happens when both changed the same part. Personal and sharing fields are
/// merged field by field (the changed side wins); the sharing is [theirs]'s.
NoteModel mergeNote({
  required NoteModel base,
  required NoteModel mine,
  required NoteModel theirs,
}) {
  final b = base.toJson();
  final m = mine.toJson();
  final t = theirs.toJson();
  final merged = <String, dynamic>{};
  for (final key in {...b.keys, ...m.keys, ...t.keys}) {
    merged[key] = switch (key) {
      'title' || 'content' => mergeText(
        b[key] as String? ?? '',
        m[key] as String? ?? '',
        t[key] as String? ?? '',
      ),
      'checklistItems' => [
        for (final item in mergeChecklist(
          base.checklistItems,
          mine.checklistItems,
          theirs.checklistItems,
        ))
          item.toJson(),
      ],
      // The newest edit time: the merge is one.
      'updatedAt' => mine.updatedAt.isAfter(theirs.updatedAt) ? m[key] : t[key],
      _ => _sameJson(m[key], b[key]) ? t[key] : m[key],
    };
  }
  merged.removeWhere((_, v) => v == null);
  return NoteModel.fromJson(merged).withSharingOf(theirs);
}

bool _sameJson(Object? a, Object? b) => jsonEncode(a) == jsonEncode(b);

/// Three-way merge of a text: the changes of [mine] and [theirs] from
/// [base] are both applied. They are found line by line; where both sides
/// changed the same lines, word by word inside them; if they changed the
/// same words too, both versions of those lines are kept (mine first), so
/// nothing typed is lost.
String mergeText(String base, String mine, String theirs) {
  if (mine == theirs || theirs == base) return mine;
  if (mine == base) return theirs;
  return _merge3(
    _lines(base),
    _lines(mine),
    _lines(theirs),
    byWords: true,
  )!.join();
}

/// Lines with their line break, so joining them gives the text back.
List<String> _lines(String s) =>
    RegExp(r'[^\n]*\n|[^\n]+').allMatches(s).map((m) => m[0]!).toList();

/// Words and the whitespace between them, as separate tokens.
List<String> _words(String s) =>
    RegExp(r'\s+|\S+').allMatches(s).map((m) => m[0]!).toList();

/// [base] range `[start, end)` replaced by [tokens].
class _Hunk {
  const _Hunk(this.start, this.end, this.tokens, {required this.mine});
  final int start;
  final int end;
  final List<String> tokens;
  final bool mine;
}

/// Above this size (tokens × tokens) the changed middle is one hunk instead
/// of a diff: a coarser merge, but no slow one on a huge note.
const _maxDiffCells = 4000000;

/// The hunks turning [a] into [b], in order and not overlapping.
List<_Hunk> _diff(List<String> a, List<String> b, {required bool mine}) {
  var pre = 0;
  while (pre < a.length && pre < b.length && a[pre] == b[pre]) {
    pre++;
  }
  var suf = 0;
  while (suf < a.length - pre &&
      suf < b.length - pre &&
      a[a.length - 1 - suf] == b[b.length - 1 - suf]) {
    suf++;
  }
  final n = a.length - pre - suf;
  final m = b.length - pre - suf;
  if (n == 0 && m == 0) return const [];
  if (n == 0 || m == 0 || n * m > _maxDiffCells) {
    return [_Hunk(pre, pre + n, b.sublist(pre, pre + m), mine: mine)];
  }
  // Longest common subsequence of the middles, from the end.
  final lcs = List.generate(n + 1, (_) => List.filled(m + 1, 0));
  for (var i = n - 1; i >= 0; i--) {
    for (var j = m - 1; j >= 0; j--) {
      lcs[i][j] =
          a[pre + i] == b[pre + j]
              ? lcs[i + 1][j + 1] + 1
              : (lcs[i + 1][j] >= lcs[i][j + 1]
                  ? lcs[i + 1][j]
                  : lcs[i][j + 1]);
    }
  }
  final hunks = <_Hunk>[];
  var i = 0, j = 0;
  int? hi, hj;
  void close() {
    if (hi == null) return;
    hunks.add(
      _Hunk(pre + hi!, pre + i, b.sublist(pre + hj!, pre + j), mine: mine),
    );
    hi = hj = null;
  }

  while (i < n || j < m) {
    if (i < n && j < m && a[pre + i] == b[pre + j]) {
      close();
      i++;
      j++;
    } else {
      hi ??= i;
      hj ??= j;
      if (j < m && (i == n || lcs[i][j + 1] >= lcs[i + 1][j])) {
        j++;
      } else {
        i++;
      }
    }
  }
  close();
  return hunks;
}

/// [base] range `[start, end)` with [hunks] (inside it) applied.
List<String> _apply(List<String> base, int start, int end, List<_Hunk> hunks) {
  final out = <String>[];
  var pos = start;
  for (final h in hunks) {
    out
      ..addAll(base.sublist(pos, h.start))
      ..addAll(h.tokens);
    pos = h.end;
  }
  return out..addAll(base.sublist(pos, end));
}

/// The tokens with the changes of both sides; where they clash, [byWords]
/// retries on the words of the clashing lines, else both versions are kept
/// — or null when not [byWords] (the caller keeps whole lines instead).
List<String>? _merge3(
  List<String> base,
  List<String> mine,
  List<String> theirs, {
  required bool byWords,
}) {
  final hunks = [
    ..._diff(base, mine, mine: true),
    ..._diff(base, theirs, mine: false),
  ]..sort((x, y) => x.start.compareTo(y.start));
  final out = <String>[];
  var pos = 0;
  var k = 0;
  while (k < hunks.length) {
    // A group: hunks overlapping each other, or inserting at one place.
    final start = hunks[k].start;
    var end = hunks[k].end;
    final group = [hunks[k++]];
    while (k < hunks.length &&
        (hunks[k].start < end || hunks[k].start == start)) {
      if (hunks[k].end > end) end = hunks[k].end;
      group.add(hunks[k++]);
    }
    out.addAll(base.sublist(pos, start));
    pos = end;
    final mineHunks = group.where((h) => h.mine).toList();
    final theirHunks = group.where((h) => !h.mine).toList();
    final mineSide = _apply(base, start, end, mineHunks);
    if (theirHunks.isEmpty) {
      out.addAll(mineSide);
      continue;
    }
    final theirSide = _apply(base, start, end, theirHunks);
    if (mineHunks.isEmpty || _sameTokens(mineSide, theirSide)) {
      out.addAll(theirSide);
      continue;
    }
    // Both changed these lines.
    if (!byWords) return null;
    final words = _merge3(
      _words(base.sublist(start, end).join()),
      _words(mineSide.join()),
      _words(theirSide.join()),
      byWords: false,
    );
    if (words != null) {
      out.add(words.join());
    } else {
      out
        ..addAll(_endingWithBreak(mineSide))
        ..addAll(theirSide);
    }
  }
  return out..addAll(base.sublist(pos));
}

bool _sameTokens(List<String> a, List<String> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

/// [lines] with a line break at the end, so the other version kept after
/// them starts on its own line.
List<String> _endingWithBreak(List<String> lines) =>
    lines.isEmpty || lines.last.endsWith('\n')
        ? lines
        : [...lines.take(lines.length - 1), '${lines.last}\n'];

/// Three-way merge of checklist items, matched by id: items added by either
/// side are kept, an item removed by one side goes unless the other changed
/// it, and an item changed by both gets the text of both ([mergeText]) and
/// the tick of whoever changed it. The order is the one of the side that
/// reordered (mine if both), with the other side's new items placed after
/// the item they followed there.
List<ChecklistItem> mergeChecklist(
  List<ChecklistItem> base,
  List<ChecklistItem> mine,
  List<ChecklistItem> theirs,
) {
  final b = {for (final i in base) i.id: i};
  final m = {for (final i in mine) i.id: i};
  final t = {for (final i in theirs) i.id: i};
  bool same(ChecklistItem? x, ChecklistItem? y) =>
      x != null && y != null && x.text == y.text && x.isChecked == y.isChecked;

  final baseOrder = base.map((i) => i.id).toList();
  final mineOrder = mine.map((i) => i.id).toList();
  final theirOrder = theirs.map((i) => i.id).toList();
  // Moved items: the kept base items are no longer in the base order.
  bool reordered(List<String> side, Map<String, ChecklistItem> sideById) =>
      !_sameTokens(
        side.where(b.containsKey).toList(),
        baseOrder.where(sideById.containsKey).toList(),
      );
  final (first, second) =
      reordered(mineOrder, m) || !reordered(theirOrder, t)
          ? (mineOrder, theirOrder)
          : (theirOrder, mineOrder);
  final order = [...first];
  for (var i = 0; i < second.length; i++) {
    final id = second[i];
    if (order.contains(id)) continue;
    final after = i == 0 ? -1 : order.indexOf(second[i - 1]);
    order.insert(after + 1, id);
  }

  final merged = <ChecklistItem>[];
  for (final id in order) {
    final bi = b[id], mi = m[id], ti = t[id];
    if (bi == null) {
      // Added: by one side, or (same id) by both.
      merged.add(mi ?? ti!);
      continue;
    }
    if (mi == null || ti == null) {
      // Removed by one side: kept only if the other changed it.
      final other = mi ?? ti;
      if (other != null && !same(other, bi)) merged.add(other);
      continue;
    }
    merged.add(
      ChecklistItem(
        id: id,
        text: mergeText(bi.text, mi.text, ti.text),
        isChecked: mi.isChecked != bi.isChecked ? mi.isChecked : ti.isChecked,
      ),
    );
  }
  return merged;
}

/// True if [a] and [b] are different versions of a note: who changed it and
/// when, and its place in the custom order, aside.
bool noteDiffers(NoteModel a, NoteModel b) {
  Map<String, dynamic> json(NoteModel n) =>
      n.toJson()
        ..remove('updatedAt')
        ..remove('updatedBy')
        ..remove('sortIndex');
  return !_sameJson(json(a), json(b));
}

/// [merged] with the whitespace [typed] has around its text (trimmed away
/// when saved): merging the text a user is typing must not move their
/// cursor off a trailing space or new line.
String withEdgesOf(String merged, String typed) {
  final core = typed.trim();
  if (core.isEmpty) return merged.isEmpty ? typed : merged;
  final start = typed.indexOf(core);
  return typed.substring(0, start) +
      merged +
      typed.substring(start + core.length);
}
