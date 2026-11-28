// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

/// Icon picked for a plain event card (see `CalendarItemStyle.icon`), saved
/// by [name]: never rename a value, only add new ones. An event without one
/// ([CalendarEventModel.icon] null) shows the generic calendar icon. The
/// glyph of each value is in `eventIconData` (`calendar_event_style.dart`),
/// its group in the picker in `eventIconGroups` (`event_icon_picker.dart`).
enum EventIcon {
  // General
  event,
  star,
  heart,
  party,
  gift,
  money,
  call,

  // Work and study
  work,
  meeting,
  computer,
  presentation,
  school,
  study,

  // Sport
  sport,
  running,
  cycling,
  swimming,
  soccer,
  basketball,
  volleyball,
  tennis,
  baseball,
  football,
  rugby,
  golf,
  hockey,
  handball,
  cricket,
  hiking,
  skiing,
  snowboarding,
  iceSkating,
  surfing,
  sailing,
  kayaking,
  rowing,
  diving,
  yoga,
  gymnastics,
  martialArts,
  boxing,
  motorsports,
  skateboarding,
  esports,

  // Leisure
  music,
  movie,
  theater,
  museum,
  art,
  photo,
  restaurant,
  pizza,
  coffee,
  bar,
  nature,
  beach,

  // Travel
  travel,
  car,
  train,
  bus,
  boat,
  hotel,
  luggage,
  fuel,

  // Home and health
  home,
  shopping,
  cleaning,
  laundry,
  repair,
  childCare,
  pet,
  health,
  medication,
  spa,
  volunteer;

  /// The icon saved as [name]; null when missing or unknown.
  static EventIcon? fromName(Object? name) {
    for (final i in values) {
      if (i.name == name) return i;
    }
    return null;
  }
}
