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
import 'ics_import_flow.dart';
import '../../l10n/l10n.dart';
import '../../models/imported_calendar.dart';
import '../../providers/calendar_provider.dart';
import '../../theme/app_colors.dart';
import '../../providers/imported_calendars_provider.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/shared/app_dialogs.dart';
import '../../widgets/shared/error_feedback.dart';
import '../../widgets/style_editor/color_picker_widget.dart';

/// The calendars imported from ICS files: each can be shown or hidden in
/// the calendar views, renamed, colored, or removed together with its
/// events; a new one can be imported from an `.ics` file.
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
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.file_upload_outlined),
            title: Text(context.l10n.settingsImportIcs),
            // The SnackBar shows on the calendar screen, under the sheet.
            onTap: () => importIcsFromFile(hostContext, ref),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
      ),
    );
  }
}

/// [color] as shown in the current theme: a note swatch picked in the
/// other theme becomes its counterpart.
Color _shown(Color color, bool isDark) {
  final from =
      isDark ? AppColors.noteSwatchesLight : AppColors.noteSwatchesDark;
  final to = isDark ? AppColors.noteSwatchesDark : AppColors.noteSwatchesLight;
  final i = from.indexOf(color);
  return i >= 0 ? to[i] : color;
}

enum _Action { rename, color, remove }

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

  Future<void> _pickColor(BuildContext context, WidgetRef ref) async {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final current = calendar.color;
    final notifier = ref.read(importedCalendarsProvider.notifier);
    await showAppSheet<void>(
      context,
      builder:
          (ctx) => Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  ctx.l10n.calendarColor,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: AppSpacing.lg),
                ColorPickerWidget(
                  current:
                      current == null
                          ? Colors.transparent
                          : _shown(current, isDark),
                  isDark: isDark,
                  onPick: (color) {
                    notifier.setColor(calendar.id, color);
                    Navigator.pop(ctx);
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.format_color_reset_outlined),
                  title: Text(ctx.l10n.calendarColorDefault),
                  selected: current == null,
                  onTap: () {
                    notifier.setColor(calendar.id, null);
                    Navigator.pop(ctx);
                  },
                ),
              ],
            ),
          ),
    );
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
      title: Row(
        children: [
          if (calendar.color case final color?) ...[
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: _shown(
                  color,
                  Theme.of(context).brightness == Brightness.dark,
                ),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
          ],
          Flexible(
            child: Text(
              calendar.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      subtitle: Text(context.l10n.calendarsEventCount(count)),
      secondary: PopupMenuButton<_Action>(
        tooltip: context.l10n.calendarsOptions,
        onSelected:
            (action) => switch (action) {
              _Action.rename => _rename(context, ref),
              _Action.color => _pickColor(context, ref),
              _Action.remove => _remove(context, ref),
            },
        itemBuilder:
            (ctx) => [
              PopupMenuItem(
                value: _Action.rename,
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.edit_outlined),
                  title: Text(ctx.l10n.calendarsRename),
                ),
              ),
              PopupMenuItem(
                value: _Action.color,
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.palette_outlined),
                  title: Text(ctx.l10n.calendarColor),
                ),
              ),
              PopupMenuItem(
                value: _Action.remove,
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
