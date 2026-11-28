import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taskenda/models/calendar_model.dart';
import 'package:taskenda/screens/calendar/calendar_event_style.dart';
import 'package:taskenda/screens/calendar/event_icon_picker.dart';
import 'package:taskenda/theme/app_colors.dart';
import 'package:taskenda/theme/app_theme.dart';
import 'package:taskenda/utils/recurrence.dart';

CalendarEventModel _event(
  String title, {
  bool allDay = false,
  bool birthday = false,
  Color? color,
}) => CalendarEventModel(
  title: title,
  startTime: DateTime(2026, 11, 27, 19),
  endTime: DateTime(2026, 11, 27, 20),
  isAllDay: allDay || birthday,
  isBirthday: birthday,
  recurrence: birthday ? RecurrenceType.yearly : RecurrenceType.none,
  color: color,
);

void main() {
  final scheme = AppTheme.lightScheme;

  test('the automatic color depends only on the title', () {
    expect(
      autoEventSwatchIndex('Palestra', 'a'),
      autoEventSwatchIndex('  palestra ', 'b'),
    );
    // Stable across runs and platforms: a fixed FNV-1a value.
    expect(autoEventSwatchIndex('Palestra', ''), 756338323 % 9);
    final indexes = {
      for (final t in [
        'Palestra',
        'Dentista',
        'Riunione',
        'Cena',
        'Volo',
        'Ufficio',
      ])
        autoEventSwatchIndex(t, ''),
    };
    expect(indexes.length, greaterThan(1));
    expect(indexes.every((i) => i >= 0 && i < 9), isTrue);
  });

  test('plain events get an automatic color and a texture by kind', () {
    final timed = calendarItemStyle(_event('Palestra'), scheme);
    final i = autoEventSwatchIndex('Palestra', '');
    expect(timed.background, AppColors.pastelLight[i]);
    expect(timed.accent, AppColors.pastelDeep[i]);
    expect(timed.texture, EventTexture.dots);
    expect(
      calendarItemStyle(_event('Ferie', allDay: true), scheme).texture,
      EventTexture.stripes,
    );
  });

  test('a user color wins but keeps the texture; birthdays have none', () {
    final custom = calendarItemStyle(
      _event('Palestra', color: AppColors.coral),
      scheme,
    );
    expect(custom.accent, AppColors.coral);
    expect(custom.texture, EventTexture.dots);
    final birthday = calendarItemStyle(_event('Anna', birthday: true), scheme);
    expect(birthday.texture, isNull);
    expect(birthday.isFestive, isTrue);
  });

  test('a texture of its own wins; none draws nothing', () {
    final grid = _event('Palestra')..texture = EventTexture.grid;
    expect(calendarItemStyle(grid, scheme).texture, EventTexture.grid);
    final plain = _event('Ferie', allDay: true)..texture = EventTexture.none;
    expect(calendarItemStyle(plain, scheme).texture, isNull);
  });

  test('the texture is saved and read back; unknown names are automatic', () {
    final e = _event('Palestra')..texture = EventTexture.waves;
    final json = e.toJson();
    expect(json['texture'], 'waves');
    expect(CalendarEventModel.fromJson(json).texture, EventTexture.waves);
    expect(_event('A').toJson().containsKey('texture'), isFalse);
    expect(
      CalendarEventModel.fromJson({...json, 'texture': 'zigzag'}).texture,
      isNull,
    );
    expect(CalendarEventModel.sharedKeys, contains('texture'));
  });

  test('plain events show their icon, else the generic one', () {
    expect(calendarItemStyle(_event('A'), scheme).icon, Icons.event);
    final e = _event('A')..icon = EventIcon.soccer;
    expect(calendarItemStyle(e, scheme).icon, Icons.sports_soccer);
    // Birthdays keep the cake whatever icon is saved.
    final b = _event('B', birthday: true)..icon = EventIcon.soccer;
    expect(calendarItemStyle(b, scheme).icon, Icons.cake);
  });

  test('the icon is saved and read back; unknown names are the default', () {
    final e = _event('A')..icon = EventIcon.iceSkating;
    final json = e.toJson();
    expect(json['icon'], 'iceSkating');
    expect(CalendarEventModel.fromJson(json).icon, EventIcon.iceSkating);
    expect(_event('A').toJson().containsKey('icon'), isFalse);
    expect(CalendarEventModel.fromJson({...json, 'icon': 'x'}).icon, isNull);
    expect(CalendarEventModel.sharedKeys, contains('icon'));
  });

  test('every icon but the default is in exactly one picker group', () {
    final grouped = [for (final (_, icons) in eventIconGroups) ...icons];
    expect(grouped.toSet().length, grouped.length);
    expect(grouped.toSet(), {...EventIcon.values}..remove(EventIcon.event));
  });
}
