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

/// Name of a card icon; null is the default one.
String eventIconLabel(AppLocalizations l, EventIcon? icon) => switch (icon) {
  null => l.eventIconDefault,
  EventIcon.event => l.eventIconEvent,
  EventIcon.work => l.eventIconWork,
  EventIcon.meeting => l.eventIconMeeting,
  EventIcon.call => l.eventIconCall,
  EventIcon.school => l.eventIconSchool,
  EventIcon.study => l.eventIconStudy,
  EventIcon.sport => l.eventIconSport,
  EventIcon.health => l.eventIconHealth,
  EventIcon.travel => l.eventIconTravel,
  EventIcon.car => l.eventIconCar,
  EventIcon.restaurant => l.eventIconRestaurant,
  EventIcon.coffee => l.eventIconCoffee,
  EventIcon.shopping => l.eventIconShopping,
  EventIcon.party => l.eventIconParty,
  EventIcon.gift => l.eventIconGift,
  EventIcon.music => l.eventIconMusic,
  EventIcon.movie => l.eventIconMovie,
  EventIcon.home => l.eventIconHome,
  EventIcon.pet => l.eventIconPet,
  EventIcon.money => l.eventIconMoney,
  EventIcon.beach => l.eventIconBeach,
  EventIcon.nature => l.eventIconNature,
  EventIcon.star => l.eventIconStar,
  EventIcon.heart => l.eventIconHeart,
};

/// Sheet with every icon in the colors of [sample]'s card; resolves to the
/// picked one in a record (`(null,)` = default), or null when dismissed.
/// [EventIcon.event] is left out: it is what the default shows.
Future<(EventIcon?,)?> showEventIconPicker(
  BuildContext context, {
  required CalendarEventModel sample,
}) => showAppSheet<(EventIcon?,)>(
  context,
  builder: (ctx) {
    final style = calendarItemStyle(sample, Theme.of(ctx).colorScheme);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            ctx.l10n.eventIcon,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            ctx.l10n.eventIconDefaultHint,
            textAlign: TextAlign.center,
            style: Theme.of(ctx).textTheme.bodySmall,
          ),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final i in <EventIcon?>[
                null,
                ...EventIcon.values.where((i) => i != EventIcon.event),
              ])
                _IconSwatch(
                  icon: eventIconData(i ?? EventIcon.event),
                  label: eventIconLabel(ctx.l10n, i),
                  style: style,
                  selected: sample.icon == i,
                  onTap: () => Navigator.pop(ctx, (i,)),
                ),
            ],
          ),
        ],
      ),
    );
  },
);

/// A round button with [icon] on the card background of [style].
class _IconSwatch extends StatelessWidget {
  const _IconSwatch({
    required this.icon,
    required this.label,
    required this.style,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final CalendarItemStyle style;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Tooltip(
      message: label,
      child: Semantics(
        button: true,
        selected: selected,
        label: label,
        excludeSemantics: true,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: style.background,
              border: Border.all(
                color: selected ? scheme.primary : scheme.outlineVariant,
                width: selected ? 2 : 1,
              ),
            ),
            child: Icon(icon, size: 22, color: style.foreground),
          ),
        ),
      ),
    );
  }
}
