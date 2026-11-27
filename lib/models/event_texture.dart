// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

/// Light pattern drawn behind the content of a plain event card (see
/// `CalendarItemStyle.texture`). An event without one of its own
/// ([CalendarEventModel.texture] null) gets [stripes] when all-day and
/// [dots] when timed, so the two kinds differ even with the same color.
enum EventTexture {
  /// No pattern: the plain background.
  none,

  /// Diagonal stripes (all-day events by default).
  stripes,

  /// Staggered dots (timed events by default).
  dots,

  /// Squared paper.
  grid,

  /// Horizontal waves.
  waves;

  /// The texture saved as [name]; null when missing or unknown.
  static EventTexture? fromName(Object? name) {
    for (final t in values) {
      if (t.name == name) return t;
    }
    return null;
  }
}
