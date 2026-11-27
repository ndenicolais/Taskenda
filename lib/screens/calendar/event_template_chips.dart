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
import '../../l10n/l10n.dart';
import '../../models/event_template.dart';
import '../../providers/settings/event_templates_provider.dart';
import '../../theme/app_spacing.dart';

/// The event templates (Settings › Calendar) as a scrolling row of chips,
/// in the editor of a new event; nothing when there are none.
class EventTemplateChips extends ConsumerWidget {
  const EventTemplateChips({super.key, required this.onPicked});

  final ValueChanged<EventTemplate> onPicked;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templates = ref.watch(eventTemplatesProvider);
    if (templates.isEmpty) return const SizedBox.shrink();
    return Semantics(
      container: true,
      label: context.l10n.eventTemplatesTitle,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final t in templates)
              Padding(
                padding: const EdgeInsets.only(right: AppSpacing.sm),
                child: ActionChip(
                  avatar: t.emoji.isEmpty ? null : Text(t.emoji),
                  label: Text(t.name),
                  onPressed: () => onPicked(t),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
