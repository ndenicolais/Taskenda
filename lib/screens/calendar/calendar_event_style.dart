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
import '../../models/calendar_model.dart';
import '../../models/event_icon.dart';
import '../../theme/app_colors.dart';
import 'calendar_event_texture.dart';

export 'calendar_event_texture.dart' show EventTexture, EventTexturePainter;
export '../../models/event_icon.dart' show EventIcon;

/// Glyph of an [EventIcon]; [EventIcon.event] is also the default of an
/// event without an icon of its own.
IconData eventIconData(EventIcon icon) => switch (icon) {
  EventIcon.event => Icons.event,
  EventIcon.star => Icons.star,
  EventIcon.heart => Icons.favorite,
  EventIcon.party => Icons.celebration,
  EventIcon.gift => Icons.card_giftcard,
  EventIcon.money => Icons.payments,
  EventIcon.call => Icons.call,
  EventIcon.work => Icons.work,
  EventIcon.meeting => Icons.groups,
  EventIcon.computer => Icons.computer,
  EventIcon.presentation => Icons.co_present,
  EventIcon.school => Icons.school,
  EventIcon.study => Icons.menu_book,
  EventIcon.sport => Icons.fitness_center,
  EventIcon.running => Icons.directions_run,
  EventIcon.cycling => Icons.directions_bike,
  EventIcon.swimming => Icons.pool,
  EventIcon.soccer => Icons.sports_soccer,
  EventIcon.basketball => Icons.sports_basketball,
  EventIcon.volleyball => Icons.sports_volleyball,
  EventIcon.tennis => Icons.sports_tennis,
  EventIcon.baseball => Icons.sports_baseball,
  EventIcon.football => Icons.sports_football,
  EventIcon.rugby => Icons.sports_rugby,
  EventIcon.golf => Icons.sports_golf,
  EventIcon.hockey => Icons.sports_hockey,
  EventIcon.handball => Icons.sports_handball,
  EventIcon.cricket => Icons.sports_cricket,
  EventIcon.hiking => Icons.hiking,
  EventIcon.skiing => Icons.downhill_skiing,
  EventIcon.snowboarding => Icons.snowboarding,
  EventIcon.iceSkating => Icons.ice_skating,
  EventIcon.surfing => Icons.surfing,
  EventIcon.sailing => Icons.sailing,
  EventIcon.kayaking => Icons.kayaking,
  EventIcon.rowing => Icons.rowing,
  EventIcon.diving => Icons.scuba_diving,
  EventIcon.yoga => Icons.self_improvement,
  EventIcon.gymnastics => Icons.sports_gymnastics,
  EventIcon.martialArts => Icons.sports_martial_arts,
  EventIcon.boxing => Icons.sports_mma,
  EventIcon.motorsports => Icons.sports_motorsports,
  EventIcon.skateboarding => Icons.skateboarding,
  EventIcon.esports => Icons.sports_esports,
  EventIcon.music => Icons.music_note,
  EventIcon.movie => Icons.movie,
  EventIcon.theater => Icons.theater_comedy,
  EventIcon.museum => Icons.museum,
  EventIcon.art => Icons.palette,
  EventIcon.photo => Icons.photo_camera,
  EventIcon.restaurant => Icons.restaurant,
  EventIcon.pizza => Icons.local_pizza,
  EventIcon.coffee => Icons.local_cafe,
  EventIcon.bar => Icons.local_bar,
  EventIcon.nature => Icons.park,
  EventIcon.beach => Icons.beach_access,
  EventIcon.travel => Icons.flight,
  EventIcon.car => Icons.directions_car,
  EventIcon.train => Icons.train,
  EventIcon.bus => Icons.directions_bus,
  EventIcon.boat => Icons.directions_boat,
  EventIcon.hotel => Icons.hotel,
  EventIcon.luggage => Icons.luggage,
  EventIcon.fuel => Icons.local_gas_station,
  EventIcon.home => Icons.home,
  EventIcon.shopping => Icons.shopping_cart,
  EventIcon.cleaning => Icons.cleaning_services,
  EventIcon.laundry => Icons.local_laundry_service,
  EventIcon.repair => Icons.build,
  EventIcon.childCare => Icons.child_care,
  EventIcon.pet => Icons.pets,
  EventIcon.health => Icons.local_hospital,
  EventIcon.medication => Icons.medication,
  EventIcon.spa => Icons.spa,
  EventIcon.volunteer => Icons.volunteer_activism,
};

/// Colors and icon of a calendar entry, shared by every calendar view so the
/// same kind of entry always looks the same (list cards, month and week chips).
class CalendarItemStyle {
  const CalendarItemStyle({
    required this.background,
    required this.foreground,
    required this.accent,
    this.icon,
    this.isDone = false,
    this.festiveEnd,
    this.texture,
  });

  /// Pattern behind plain events (not tasks, holidays, birthdays or name
  /// days): the event's own [CalendarEventModel.texture], else stripes when
  /// all-day and dots when timed; null for none. Drawn on the larger shapes
  /// only (list cards, day / week blocks).
  final EventTexture? texture;

  /// Color of the [texture]: the [accent], faded so text stays readable.
  Color textureColor(bool isDark) =>
      accent.withValues(alpha: isDark ? 0.10 : 0.07);

  /// Second gradient stop of birthdays and name days, whose list cards are
  /// larger and festive; null for every other kind.
  final Color? festiveEnd;

  bool get isFestive => festiveEnd != null;

  /// Card fill: very light tint of the category (dark tint in dark theme).
  final Color background;
  final Color foreground;

  /// Category color of the kind: side bar, small markers and icons drawn on
  /// the plain surface (where the tint would be barely visible).
  final Color accent;
  final IconData? icon;

  /// A completed task: shown faded and struck through.
  final bool isDone;

  TextDecoration? get decoration => isDone ? TextDecoration.lineThrough : null;

  /// Side bar in the [accent] color, drawn on the left edge of the entry.
  /// A non-uniform border can't have a radius: clip the rounded shape
  /// outside of it (Material clipBehavior or ClipRRect).
  Border sideBar(double width) =>
      Border(left: BorderSide(color: accent, width: width));
}

/// Accent of birthdays and name days (also their switches in the editor).
const birthdayColor = AppColors.blue;
const nameDayColor = AppColors.amber;

/// A kind of entry: its [accent] (category color, for the side bar and the
/// icons) and its background in each theme (very light / dark tint).
typedef _Swatch = ({Color light, Color dark, Color accent});

_Swatch _category(Color accent) => (
  light: AppColors.tintLight(accent),
  dark: AppColors.tintDark(accent),
  accent: accent,
);

final _Swatch _taskSwatch = _category(AppColors.teal);
final _Swatch _birthdaySwatch = _category(birthdayColor);
final _Swatch _nameDaySwatch = _category(nameDayColor);
final _Swatch _holidaySwatch = _category(AppColors.coral);

/// Tasks, birthdays, name days and holidays each get their own category
/// color. Other events get a color of the pastel palette picked from their
/// title ([autoEventSwatchIndex]: the same title, the same color) and a
/// [EventTexture] by kind. An event with a [CalendarEventModel.color] or
/// [CalendarEventModel.texture] uses that one instead (birthdays and name days keep their icon and festive
/// gradient). Their icon is the event's [CalendarEventModel.icon], else the
/// generic [EventIcon.event].
CalendarItemStyle calendarItemStyle(
  CalendarEventModel item,
  ColorScheme colorScheme,
) {
  final isDark = colorScheme.brightness == Brightness.dark;
  if (item is TaskCalendarEvent) {
    // The task icon, not a checkbox: tapping opens the task, it does not
    // toggle it. Completion shows as faded, struck-through text.
    return _style(
      _taskSwatch,
      isDark,
      Icons.task_alt,
      isDone: item.task.isCompleted,
    );
  }
  if (item is HolidayCalendarEvent) {
    return item.holiday.isPublic
        ? _style(
          _holidaySwatch,
          isDark,
          Icons.flag,
          festiveEnd: _festiveEnd(AppColors.teal, isDark),
        )
        : _style(_holidaySwatch, isDark, Icons.favorite_border);
  }
  final custom = item.color ?? item.calendarColor;
  if (item.isBirthday) {
    return _style(
      custom != null ? _customSwatch(custom) : _birthdaySwatch,
      isDark,
      Icons.cake,
      festiveEnd: _festiveEnd(AppColors.violet, isDark),
    );
  }
  if (item.isNameDay) {
    return _style(
      custom != null ? _customSwatch(custom) : _nameDaySwatch,
      isDark,
      Icons.auto_awesome,
      festiveEnd: _festiveEnd(AppColors.coral, isDark),
    );
  }
  final texture =
      item.texture ??
      (item.isAllDay ? EventTexture.stripes : EventTexture.dots);
  return _style(
    custom != null ? _customSwatch(custom) : _autoSwatch(item),
    isDark,
    eventIconData(item.icon ?? EventIcon.event),
    texture: texture == EventTexture.none ? null : texture,
  );
}

/// Pastel families an event can get automatically: all but the grey one.
const _autoFamilies = 9;

/// Index (in the pastel families) of the automatic color of an event titled
/// [title]: FNV-1a of the trimmed, lower-case title, stable across runs and
/// platforms (unlike [String.hashCode]). An empty title falls back to
/// [fallback] (the id).
int autoEventSwatchIndex(String title, String fallback) {
  final key = title.trim().toLowerCase();
  var hash = 0x811c9dc5;
  for (final unit in (key.isEmpty ? fallback : key).codeUnits) {
    hash = ((hash ^ unit) * 0x01000193) & 0xFFFFFFFF;
  }
  return hash % _autoFamilies;
}

_Swatch _autoSwatch(CalendarEventModel item) {
  final i = autoEventSwatchIndex(item.title, item.id);
  return (
    light: AppColors.pastelLight[i],
    dark: AppColors.pastelDark[i],
    accent: AppColors.pastelDeep[i],
  );
}

Color _festiveEnd(Color color, bool isDark) =>
    isDark ? AppColors.tintDark(color) : AppColors.tintLight(color);

/// A user-picked event color. A palette swatch (picked in either theme) maps
/// to the swatch at the same position in the current theme, with the deep
/// tone of its family as accent (blue-grey for white and black); any other
/// color is the accent itself, on its own light / dark tint.
_Swatch _customSwatch(Color color) {
  var i = AppColors.noteSwatchesLight.indexOf(color);
  if (i < 0) i = AppColors.noteSwatchesDark.indexOf(color);
  if (i < 0) return _category(color);
  return (
    light: AppColors.noteSwatchesLight[i],
    dark: AppColors.noteSwatchesDark[i],
    accent: AppColors.swatchAccent(i),
  );
}

CalendarItemStyle _style(
  _Swatch swatch,
  bool isDark,
  IconData? icon, {
  bool isDone = false,
  Color? festiveEnd,
  EventTexture? texture,
}) {
  final opaque = isDark ? swatch.dark : swatch.light;
  return CalendarItemStyle(
    background: isDone ? opaque.withValues(alpha: 0.55) : opaque,
    foreground: AppColors.contrastingTextColor(opaque),
    accent: swatch.accent,
    icon: icon,
    isDone: isDone,
    festiveEnd: festiveEnd,
    texture: texture,
  );
}
