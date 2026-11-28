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
import '../../models/imported_calendar.dart';
import '../../providers/calendar_provider.dart';
import '../../providers/imported_calendars_provider.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/shared/app_dialogs.dart';
import '../../widgets/shared/error_feedback.dart';

/// The calendars imported from ICS files: each can be shown or hidden in
/// the calendar views, renamed, or removed together with its events.
Future<void> showImportedCalendarsSheet(BuildContext context) =>
    showAppSheet<void>(
      context,
      isScrollControlled: true,
      builder: (_) => _ImportedCalendarsSheet(hostContext: context),
    );

class _ImportedCalendarsSheet extends ConsumerWidget {
  const _ImportedCalendarsSheet({required this.hostContext});

  /// Outlives the tiles: a failed removal is reported there.
  final BuildContext hostContext;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final calendars = ref.watch(importedCalendarsProvider);
    final counts = <String, int>{};
    for (final e in ref.watch(activeEventsProvider)) {
      final id = e.calendarId;
      if (id != null) counts[id] = (counts[id] ?? 0) + 1;
    }
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.7,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.sm,
            ),
            child: Text(
              context.l10n.calendarsTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          if (calendars.isEmpty)
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Text(context.l10n.calendarsEmpty),
            )
          else
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final c in calendars)
                    _CalendarTile(
                      calendar: c,
                      count: counts[c.id] ?? 0,
                      hostContext: hostContext,
                    ),
                ],
              ),
            ),
          const SizedBox(height: AppSpacing.sm),
        ],
      ),
    );
  }
}

class _CalendarTile extends ConsumerWidget {
  const _CalendarTile({
    required this.calendar,
    required this.count,
    required this.hostContext,
  });

  final ImportedCalendar calendar;
  final int count;
  final BuildContext hostContext;

  Future<void> _rename(BuildContext context, WidgetRef ref) async {
    final name = await showAppTextInputDialog(
      context,
      title: context.l10n.calendarsRenameTitle,
      hintText: context.l10n.calendarsNameHint,
      confirmLabel: context.l10n.commonSave,
      initialValue: calendar.name,
      textCapitalization: TextCapitalization.sentences,
    );
    if (name == null || !context.mounted) return;
    ref.read(importedCalendarsProvider.notifier).rename(calendar.id, name);
  }

  Future<void> _remove(BuildContext context, WidgetRef ref) async {
    final confirmed = await showAppConfirmDialog(
      context,
      title: context.l10n.calendarsRemoveTitle,
      message: context.l10n.calendarsRemoveMessage(calendar.name, count),
      confirmLabel: context.l10n.calendarsRemove,
      destructive: true,
    );
    if (!confirmed || !hostContext.mounted) return;
    notifyOnError(
      ref.read(importedCalendarsProvider.notifier).remove(calendar.id),
      hostContext,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CheckboxListTile(
      controlAffinity: ListTileControlAffinity.leading,
      value: calendar.visible,
      onChanged:
          (v) => ref
              .read(importedCalendarsProvider.notifier)
              .setVisible(calendar.id, v ?? true),
      title: Text(calendar.name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(context.l10n.calendarsEventCount(count)),
      secondary: PopupMenuButton<bool>(
        tooltip: context.l10n.calendarsOptions,
        onSelected:
            (rename) => rename ? _rename(context, ref) : _remove(context, ref),
        itemBuilder:
            (ctx) => [
              PopupMenuItem(
                value: true,
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.edit_outlined),
                  title: Text(ctx.l10n.calendarsRename),
                ),
              ),
              PopupMenuItem(
                value: false,
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.delete_outline),
                  title: Text(ctx.l10n.calendarsRemove),
                ),
              ),
            ],
      ),
    );
  }
}
