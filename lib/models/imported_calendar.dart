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
import '../theme/app_colors.dart';

/// A calendar imported from an ICS file: its events carry [id] as
/// `CalendarEventModel.calendarId`, so it can be hidden from the calendar
/// views ([visible]), renamed, colored ([color]) or removed with all its
/// events.
class ImportedCalendar {
  const ImportedCalendar({
    required this.id,
    required this.name,
    String? sourceName,
    this.visible = true,
    this.color,
    required this.importedAt,
  }) : sourceName = sourceName ?? name;

  final String id;

  /// Shown in the app; the user can rename it.
  final String name;

  /// The name the file gave it (`X-WR-CALNAME`), kept when renamed so the
  /// same file imported again still adds to this calendar.
  final String sourceName;
  final bool visible;

  /// Card fill of its events that have no color of their own (a note
  /// swatch, shown as its counterpart in the other theme); null keeps the
  /// automatic one.
  final Color? color;
  final DateTime importedAt;

  ImportedCalendar copyWith({
    String? name,
    bool? visible,
    Color? color,
    bool clearColor = false,
  }) => ImportedCalendar(
    id: id,
    name: name ?? this.name,
    sourceName: sourceName,
    visible: visible ?? this.visible,
    color: clearColor ? null : (color ?? this.color),
    importedAt: importedAt,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    if (sourceName != name) 'sourceName': sourceName,
    'visible': visible,
    if (color != null) 'color': color!.toARGB32(),
    'importedAt': importedAt.toIso8601String(),
  };

  /// Null when [json] is not a valid calendar.
  static ImportedCalendar? fromJson(Object? json) {
    if (json is! Map) return null;
    final id = json['id'];
    final name = json['name'];
    if (id is! String || id.isEmpty || name is! String) return null;
    return ImportedCalendar(
      id: id,
      name: name,
      sourceName: json['sourceName'] as String?,
      visible: json['visible'] as bool? ?? true,
      color:
          json['color'] is int
              ? AppColors.fromStored(json['color'] as int)
              : null,
      importedAt:
          DateTime.tryParse(json['importedAt'] as String? ?? '') ??
          DateTime(2000),
    );
  }

  static String listToJson(List<ImportedCalendar> calendars) =>
      jsonEncode([for (final c in calendars) c.toJson()]);

  /// The calendars in [raw]; invalid entries are skipped, null when [raw]
  /// is not a JSON list.
  static List<ImportedCalendar>? listFromJson(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return null;
      return [
        for (final e in decoded)
          if (fromJson(e) case final c?) c,
      ];
    } on FormatException {
      return null;
    }
  }
}
