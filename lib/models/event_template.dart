// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'dart:convert';

import 'package:flutter/painting.dart';
import 'package:uuid/uuid.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import 'calendar_model.dart';
import 'event_icon.dart';
import 'event_texture.dart';

/// A ready-made event (e.g. "Dinner" at 20:30 for two hours), customized
/// in Settings and offered in the editor of a new event: picking it fills
/// the title, times, place, description and the look of the card
/// (background color, texture and icon).
class EventTemplate {
  EventTemplate({
    String? id,
    required this.name,
    this.emoji = '',
    this.isAllDay = false,
    this.startMinutes,
    this.durationMinutes = 60,
    this.location = '',
    this.description = '',
    this.color,
    this.texture,
    this.icon,
  }) : id = id ?? const Uuid().v4();

  final String id;

  /// Shown on the chip and used as the event title.
  final String name;
  final String emoji;
  final bool isAllDay;

  /// Start time, in minutes after midnight; null keeps the time the event
  /// was created at. Ignored when [isAllDay].
  final int? startMinutes;

  /// Length of a timed event; 0 = a single time (no end).
  final int durationMinutes;
  final String location;
  final String description;

  /// Card color; null keeps the color of the event kind.
  final Color? color;

  /// Card texture; null keeps the one of the kind (stripes / dots).
  final EventTexture? texture;

  /// Card icon; null keeps the generic one.
  final EventIcon? icon;

  EventTemplate copyWith({
    String? name,
    String? emoji,
    bool? isAllDay,
    int? startMinutes,
    bool clearStart = false,
    int? durationMinutes,
    String? location,
    String? description,
    Color? color,
    bool clearColor = false,
    EventTexture? texture,
    bool clearTexture = false,
    EventIcon? icon,
    bool clearIcon = false,
  }) => EventTemplate(
    id: id,
    name: name ?? this.name,
    emoji: emoji ?? this.emoji,
    isAllDay: isAllDay ?? this.isAllDay,
    startMinutes: clearStart ? null : startMinutes ?? this.startMinutes,
    durationMinutes: durationMinutes ?? this.durationMinutes,
    location: location ?? this.location,
    description: description ?? this.description,
    color: clearColor ? null : color ?? this.color,
    texture: clearTexture ? null : texture ?? this.texture,
    icon: clearIcon ? null : icon ?? this.icon,
  );

  /// [event] (a new one) filled in from this template, on the same day.
  /// A timed event coming from an all-day one starts at 09:00 unless the
  /// template has a time, and gets [timedAlertMinutes] as its alert.
  CalendarEventModel applyTo(
    CalendarEventModel event, {
    required int timedAlertMinutes,
  }) {
    final s = event.startTime;
    final day = DateTime(s.year, s.month, s.day);
    final DateTime start;
    final DateTime end;
    if (isAllDay) {
      start = day;
      end = day.add(const Duration(days: 1));
    } else {
      final minutes = startMinutes;
      start =
          minutes != null
              ? DateTime(day.year, day.month, day.day, 0, minutes)
              : event.isAllDay
              ? DateTime(day.year, day.month, day.day, 9)
              : s;
      end = start.add(Duration(minutes: durationMinutes));
    }
    return event.copyWith(
      title: name,
      startTime: start,
      endTime: end,
      isAllDay: isAllDay,
      location: location.isEmpty ? null : location,
      description: description.isEmpty ? null : description,
      color: color,
      clearColor: color == null,
      texture: texture,
      clearTexture: texture == null,
      icon: icon,
      clearIcon: icon == null,
      alertMinutesBefore:
          !isAllDay && event.isAllDay ? timedAlertMinutes : null,
    );
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    if (emoji.isNotEmpty) 'emoji': emoji,
    if (isAllDay) 'allDay': true,
    if (startMinutes != null) 'start': startMinutes,
    'duration': durationMinutes,
    if (location.isNotEmpty) 'location': location,
    if (description.isNotEmpty) 'description': description,
    if (color != null) 'color': color!.toARGB32(),
    if (texture != null) 'texture': texture!.name,
    if (icon != null) 'icon': icon!.name,
  };

  /// Null when [json] is not a valid template.
  static EventTemplate? fromJson(Object? json) {
    if (json is! Map) return null;
    final id = json['id'], name = json['name'];
    if (id is! String || name is! String || name.trim().isEmpty) return null;
    final start = json['start'], duration = json['duration'];
    final color = json['color'];
    return EventTemplate(
      id: id,
      name: name,
      emoji: json['emoji'] is String ? json['emoji'] as String : '',
      isAllDay: json['allDay'] == true,
      startMinutes:
          start is int && start >= 0 && start < 24 * 60 ? start : null,
      durationMinutes:
          duration is int && duration >= 0 && duration <= 24 * 60
              ? duration
              : 60,
      location: json['location'] is String ? json['location'] as String : '',
      description:
          json['description'] is String ? json['description'] as String : '',
      color: color is int ? AppColors.fromStored(color) : null,
      texture: EventTexture.fromName(json['texture']),
      icon: EventIcon.fromName(json['icon']),
    );
  }

  static String listToJson(List<EventTemplate> templates) =>
      jsonEncode([for (final t in templates) t.toJson()]);

  /// The templates in [raw]; invalid entries are skipped, null when [raw]
  /// is not a JSON list.
  static List<EventTemplate>? listFromJson(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return null;
      return [
        for (final e in decoded)
          if (fromJson(e) case final t?) t,
      ];
    } on FormatException {
      return null;
    }
  }
}

/// The templates offered before the user changes them, in the UI language.
List<EventTemplate> defaultEventTemplates(AppLocalizations l) => [
  EventTemplate(
    id: 'match',
    name: l.eventTemplateMatch,
    emoji: '⚽',
    durationMinutes: 120,
  ),
  EventTemplate(
    id: 'lunch',
    name: l.eventTemplateLunch,
    emoji: '🍝',
    startMinutes: 13 * 60,
    durationMinutes: 90,
  ),
  EventTemplate(
    id: 'dinner',
    name: l.eventTemplateDinner,
    emoji: '🍽️',
    startMinutes: 20 * 60 + 30,
    durationMinutes: 120,
  ),
  EventTemplate(
    id: 'meeting',
    name: l.eventTemplateMeeting,
    emoji: '💼',
    durationMinutes: 60,
  ),
  EventTemplate(
    id: 'birthday_party',
    name: l.eventTemplateParty,
    emoji: '🎉',
    startMinutes: 20 * 60,
    durationMinutes: 180,
  ),
];
