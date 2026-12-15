// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../l10n/l10n.dart';
import '../../models/sharing.dart';
import '../../providers/auth_provider.dart';
import '../../providers/seen_edits_provider.dart';

/// The "shared" icon of an item's card, with a dot while someone else's
/// last edit of it is unseen on this device (see [hasUnseenEdit]).
class SharedIcon extends ConsumerWidget {
  const SharedIcon({
    super.key,
    required this.item,
    required this.size,
    this.color,
    this.icon = Icons.people_outline,
  });

  final Shareable<dynamic> item;
  final double size;
  final Color? color;
  final IconData icon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unseen = hasUnseenEdit(
      item,
      ref.watch(currentUidProvider),
      ref.watch(seenEditsProvider.select((m) => m[seenKey(item)])),
    );
    final l10n = context.l10n;
    final shown = Icon(
      icon,
      size: size,
      color: color,
      semanticLabel: unseen ? l10n.shareUnseenEditLabel : l10n.shareSharedLabel,
    );
    if (!unseen) return shown;
    final cs = Theme.of(context).colorScheme;
    final dot = size * 0.5;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        shown,
        Positioned(
          top: -dot / 4,
          right: -dot / 4,
          child: Container(
            width: dot,
            height: dot,
            decoration: BoxDecoration(
              color: cs.primary,
              shape: BoxShape.circle,
              border: Border.all(color: cs.surface, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}

/// Marks [item] as seen on this device while [child] shows it: when opened
/// and at every new version (edits that arrive while it is open).
class MarkSharedSeen extends ConsumerStatefulWidget {
  const MarkSharedSeen({super.key, required this.item, required this.child});

  /// Null while there is nothing saved to mark (a new item).
  final Shareable<dynamic>? item;
  final Widget child;

  @override
  ConsumerState<MarkSharedSeen> createState() => _MarkSharedSeenState();
}

class _MarkSharedSeenState extends ConsumerState<MarkSharedSeen> {
  @override
  void initState() {
    super.initState();
    _mark();
  }

  @override
  void didUpdateWidget(MarkSharedSeen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.item, widget.item)) _mark();
  }

  /// After the current frame: providers can't change while building.
  void _mark() {
    final item = widget.item;
    // Only shared items have edits by others to mark.
    if (item == null || !item.isShared) return;
    scheduleMicrotask(() {
      if (mounted) ref.read(seenEditsProvider.notifier).markSeen(item);
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// The "last modified" line of [item]'s screen, with the name of who made
/// the change when it was another member (as seen by [uid]).
String lastModifiedText(
  BuildContext context,
  Shareable<dynamic> item,
  String uid,
) {
  final date = DateFormat('dd MMM, HH:mm').format(item.updatedAt);
  final by = item.updatedBy;
  final shared = item.isShared || item.isForeignTo(uid);
  final name = shared && by != null && by != uid ? lastEditorName(item) : null;
  return name == null
      ? context.l10n.commonLastModified(date)
      : context.l10n.commonLastModifiedBy(name, date);
}
