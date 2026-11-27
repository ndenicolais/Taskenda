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
import '../../l10n/l10n.dart';
import '../../models/calendar_model.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/shared/app_dialogs.dart';
import 'calendar_event_style.dart';

/// Name of a card texture; null is the automatic one (by kind).
String eventTextureLabel(AppLocalizations l, EventTexture? texture) =>
    switch (texture) {
      null => l.eventTextureAuto,
      EventTexture.none => l.eventTextureNone,
      EventTexture.stripes => l.eventTextureStripes,
      EventTexture.dots => l.eventTextureDots,
      EventTexture.grid => l.eventTextureGrid,
      EventTexture.waves => l.eventTextureWaves,
    };

/// Sheet with every texture drawn on the card of [sample] (its colors);
/// resolves to the picked one in a record (`(null,)` = automatic), or null
/// when dismissed.
Future<(EventTexture?,)?> showEventTexturePicker(
  BuildContext context, {
  required CalendarEventModel sample,
}) => showAppSheet<(EventTexture?,)>(
  context,
  builder:
      (ctx) => Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              ctx.l10n.eventTexture,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              ctx.l10n.eventTextureAutoHint,
              textAlign: TextAlign.center,
              style: Theme.of(ctx).textTheme.bodySmall,
            ),
            const SizedBox(height: AppSpacing.lg),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.md,
              children: [
                for (final t in <EventTexture?>[null, ...EventTexture.values])
                  _Swatch(
                    event:
                        t == null
                            ? sample.copyWith(clearTexture: true)
                            : sample.copyWith(texture: t),
                    label: eventTextureLabel(ctx.l10n, t),
                    selected: sample.texture == t,
                    onTap: () => Navigator.pop(ctx, (t,)),
                  ),
              ],
            ),
          ],
        ),
      ),
);

/// A small card in the colors and texture of [event].
class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.event,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final CalendarEventModel event;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = calendarItemStyle(event, theme.colorScheme);
    final isDark = theme.brightness == Brightness.dark;
    final radius = BorderRadius.circular(8);
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: SizedBox(
          width: 84,
          child: Column(
            children: [
              Container(
                height: 48,
                foregroundDecoration: BoxDecoration(
                  borderRadius: radius,
                  border: Border.all(
                    color:
                        selected
                            ? theme.colorScheme.primary
                            : theme.colorScheme.outlineVariant,
                    width: selected ? 2 : 1,
                  ),
                ),
                child: Material(
                  color: style.background,
                  borderRadius: radius,
                  clipBehavior: Clip.antiAlias,
                  child: Container(
                    decoration: BoxDecoration(border: style.sideBar(4)),
                    child: CustomPaint(
                      size: Size.infinite,
                      painter:
                          style.texture == null
                              ? null
                              : EventTexturePainter(
                                texture: style.texture!,
                                color: style.textureColor(isDark),
                              ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
