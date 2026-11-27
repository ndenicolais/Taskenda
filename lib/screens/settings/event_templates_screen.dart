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
import '../../widgets/shared/app_dialogs.dart';
import '../../widgets/shared/empty_state.dart';
import '../calendar/calendar_event_style.dart';
import 'event_template_sheet.dart';

/// Settings › Calendar › Event templates: add, edit, delete and reorder
/// the templates offered in the editor of a new event.
class EventTemplatesScreen extends ConsumerWidget {
  const EventTemplatesScreen({super.key});

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref, [
    EventTemplate? template,
  ]) async {
    final saved = await showEventTemplateSheet(context, template: template);
    if (saved != null) ref.read(eventTemplatesProvider.notifier).save(saved);
  }

  void _delete(BuildContext context, WidgetRef ref, EventTemplate t) {
    final notifier = ref.read(eventTemplatesProvider.notifier);
    final previous = EventTemplate.listToJson(ref.read(eventTemplatesProvider));
    notifier.remove(t.id);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(context.l10n.eventTemplatesDeleted),
          action: SnackBarAction(
            label: context.l10n.commonUndo,
            onPressed: () => notifier.restoreJson(previous),
          ),
        ),
      );
  }

  Future<void> _reset(BuildContext context, WidgetRef ref) async {
    final confirmed = await showAppConfirmDialog(
      context,
      title: context.l10n.eventTemplatesReset,
      message: context.l10n.eventTemplatesResetConfirm,
      confirmLabel: context.l10n.eventTemplatesReset,
      destructive: true,
    );
    if (confirmed) ref.read(eventTemplatesProvider.notifier).resetToDefaults();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final templates = ref.watch(eventTemplatesProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.eventTemplatesTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.restart_alt),
            tooltip: l10n.eventTemplatesReset,
            onPressed: () => _reset(context, ref),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.eventTemplatesAdd,
        onPressed: () => _edit(context, ref),
        child: const Icon(Icons.add),
      ),
      body:
          templates.isEmpty
              ? EmptyState(
                icon: Icons.dashboard_customize_outlined,
                message: l10n.eventTemplatesEmpty,
                iconSize: 64,
              )
              : ReorderableListView.builder(
                padding: const EdgeInsets.only(
                  top: AppSpacing.sm,
                  bottom: AppSpacing.xxl * 2,
                ),
                itemCount: templates.length,
                buildDefaultDragHandles: false,
                onReorderItem:
                    ref.read(eventTemplatesProvider.notifier).reorder,
                itemBuilder: (_, i) {
                  final t = templates[i];
                  return ListTile(
                    key: ValueKey(t.id),
                    leading: _CardSwatch(template: t),
                    title: Text(
                      t.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      eventTemplateSummary(l10n, t),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.delete_outline),
                          tooltip: l10n.commonDelete,
                          onPressed: () => _delete(context, ref, t),
                        ),
                        ReorderableDragStartListener(
                          index: i,
                          child: const Padding(
                            padding: EdgeInsets.all(AppSpacing.sm),
                            child: Icon(Icons.drag_handle),
                          ),
                        ),
                      ],
                    ),
                    onTap: () => _edit(context, ref, t),
                  );
                },
              ),
    );
  }
}

/// The template's card background and texture, with its emoji (or the
/// initial of its name) on top.
class _CardSwatch extends StatelessWidget {
  const _CardSwatch({required this.template});

  final EventTemplate template;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = calendarItemStyle(
      eventTemplateSample(template),
      theme.colorScheme,
    );
    final isDark = theme.brightness == Brightness.dark;
    final t = template;
    return SizedBox.square(
      dimension: 40,
      child: Material(
        color: style.background,
        borderRadius: BorderRadius.circular(8),
        clipBehavior: Clip.antiAlias,
        child: Container(
          decoration: BoxDecoration(border: style.sideBar(3)),
          child: CustomPaint(
            painter:
                style.texture == null
                    ? null
                    : EventTexturePainter(
                      texture: style.texture!,
                      color: style.textureColor(isDark),
                    ),
            child: Center(
              child: Text(
                t.emoji.isEmpty ? t.name.characters.first : t.emoji,
                style: TextStyle(color: style.foreground, fontSize: 18),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
