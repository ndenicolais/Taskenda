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
/// by [name]. An event without one ([CalendarEventModel.icon] null) shows
/// the generic calendar icon. The glyph of each value is in
/// `screens/calendar/event_icon_picker.dart`.
enum EventIcon {
  event,
  work,
  meeting,
  call,
  school,
  study,
  sport,
  health,
  travel,
  car,
  restaurant,
  coffee,
  shopping,
  party,
  gift,
  music,
  movie,
  home,
  pet,
  money,
  beach,
  nature,
  star,
  heart;

  /// The icon saved as [name]; null when missing or unknown.
  static EventIcon? fromName(Object? name) {
    for (final i in values) {
      if (i.name == name) return i;
    }
    return null;
  }
}
