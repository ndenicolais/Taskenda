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
  EventIcon.star => l.eventIconStar,
  EventIcon.heart => l.eventIconHeart,
  EventIcon.party => l.eventIconParty,
  EventIcon.gift => l.eventIconGift,
  EventIcon.money => l.eventIconMoney,
  EventIcon.call => l.eventIconCall,
  EventIcon.work => l.eventIconWork,
  EventIcon.meeting => l.eventIconMeeting,
  EventIcon.computer => l.eventIconComputer,
  EventIcon.presentation => l.eventIconPresentation,
  EventIcon.school => l.eventIconSchool,
  EventIcon.study => l.eventIconStudy,
  EventIcon.sport => l.eventIconSport,
  EventIcon.running => l.eventIconRunning,
  EventIcon.cycling => l.eventIconCycling,
  EventIcon.swimming => l.eventIconSwimming,
  EventIcon.soccer => l.eventIconSoccer,
  EventIcon.basketball => l.eventIconBasketball,
  EventIcon.volleyball => l.eventIconVolleyball,
  EventIcon.tennis => l.eventIconTennis,
  EventIcon.baseball => l.eventIconBaseball,
  EventIcon.football => l.eventIconFootball,
  EventIcon.rugby => l.eventIconRugby,
  EventIcon.golf => l.eventIconGolf,
  EventIcon.hockey => l.eventIconHockey,
  EventIcon.handball => l.eventIconHandball,
  EventIcon.cricket => l.eventIconCricket,
  EventIcon.hiking => l.eventIconHiking,
  EventIcon.skiing => l.eventIconSkiing,
  EventIcon.snowboarding => l.eventIconSnowboarding,
  EventIcon.iceSkating => l.eventIconIceSkating,
  EventIcon.surfing => l.eventIconSurfing,
  EventIcon.sailing => l.eventIconSailing,
  EventIcon.kayaking => l.eventIconKayaking,
  EventIcon.rowing => l.eventIconRowing,
  EventIcon.diving => l.eventIconDiving,
  EventIcon.yoga => l.eventIconYoga,
  EventIcon.gymnastics => l.eventIconGymnastics,
  EventIcon.martialArts => l.eventIconMartialArts,
  EventIcon.boxing => l.eventIconBoxing,
  EventIcon.motorsports => l.eventIconMotorsports,
  EventIcon.skateboarding => l.eventIconSkateboarding,
  EventIcon.esports => l.eventIconEsports,
  EventIcon.music => l.eventIconMusic,
  EventIcon.movie => l.eventIconMovie,
  EventIcon.theater => l.eventIconTheater,
  EventIcon.museum => l.eventIconMuseum,
  EventIcon.art => l.eventIconArt,
  EventIcon.photo => l.eventIconPhoto,
  EventIcon.restaurant => l.eventIconRestaurant,
  EventIcon.pizza => l.eventIconPizza,
  EventIcon.coffee => l.eventIconCoffee,
  EventIcon.bar => l.eventIconBar,
  EventIcon.nature => l.eventIconNature,
  EventIcon.beach => l.eventIconBeach,
  EventIcon.travel => l.eventIconTravel,
  EventIcon.car => l.eventIconCar,
  EventIcon.train => l.eventIconTrain,
  EventIcon.bus => l.eventIconBus,
  EventIcon.boat => l.eventIconBoat,
  EventIcon.hotel => l.eventIconHotel,
  EventIcon.luggage => l.eventIconLuggage,
  EventIcon.fuel => l.eventIconFuel,
  EventIcon.home => l.eventIconHome,
  EventIcon.shopping => l.eventIconShopping,
  EventIcon.cleaning => l.eventIconCleaning,
  EventIcon.laundry => l.eventIconLaundry,
  EventIcon.repair => l.eventIconRepair,
  EventIcon.childCare => l.eventIconChildCare,
  EventIcon.pet => l.eventIconPet,
  EventIcon.health => l.eventIconHealth,
  EventIcon.medication => l.eventIconMedication,
  EventIcon.spa => l.eventIconSpa,
  EventIcon.volunteer => l.eventIconVolunteer,
};

/// The icons of the picker, by group, in [EventIcon] order. Every value but
/// [EventIcon.event] (what the default shows) is in exactly one group.
final List<(String Function(AppLocalizations), List<EventIcon>)>
eventIconGroups = [
  ((l) => l.eventIconGroupGeneral, _range(EventIcon.star, EventIcon.call)),
  ((l) => l.eventIconGroupWork, _range(EventIcon.work, EventIcon.study)),
  ((l) => l.eventIconGroupSport, _range(EventIcon.sport, EventIcon.esports)),
  ((l) => l.eventIconGroupLeisure, _range(EventIcon.music, EventIcon.beach)),
  ((l) => l.eventIconGroupTravel, _range(EventIcon.travel, EventIcon.fuel)),
  ((l) => l.eventIconGroupHome, _range(EventIcon.home, EventIcon.volunteer)),
];

/// The [EventIcon] values from [first] to [last], both included.
List<EventIcon> _range(EventIcon first, EventIcon last) =>
    EventIcon.values.sublist(first.index, last.index + 1);

/// Sheet with every icon, by group, in the colors of [sample]'s card;
/// resolves to the picked one in a record (`(null,)` = default), or null
/// when dismissed.
Future<(EventIcon?,)?> showEventIconPicker(
  BuildContext context, {
  required CalendarEventModel sample,
}) => showAppSheet<(EventIcon?,)>(
  context,
  isScrollControlled: true,
  builder: (ctx) {
    final theme = Theme.of(ctx);
    final style = calendarItemStyle(sample, theme.colorScheme);
    Widget swatch(EventIcon? i) => _IconSwatch(
      icon: eventIconData(i ?? EventIcon.event),
      label: eventIconLabel(ctx.l10n, i),
      style: style,
      selected: sample.icon == i,
      onTap: () => Navigator.pop(ctx, (i,)),
    );
    Widget grid(List<EventIcon?> icons) => Wrap(
      alignment: WrapAlignment.center,
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [for (final i in icons) swatch(i)],
    );
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(ctx).height * 0.85,
      ),
      child: SingleChildScrollView(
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
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: AppSpacing.lg),
            grid(const [null]),
            for (final (label, icons) in eventIconGroups) ...[
              const SizedBox(height: AppSpacing.lg),
              Text(
                label(ctx.l10n),
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              grid(icons),
            ],
          ],
        ),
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
