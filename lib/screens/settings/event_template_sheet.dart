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
import 'package:intl/intl.dart';
import '../../l10n/l10n.dart';
import '../../models/calendar_model.dart';
import '../../models/event_template.dart';
import '../calendar/calendar_event_style.dart';
import '../calendar/calendar_event_tile.dart';
import '../calendar/event_icon_picker.dart';
import '../calendar/event_texture_picker.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../widgets/shared/app_dialogs.dart';
import '../../widgets/style_editor/color_picker_widget.dart';

/// Durations offered for a timed template, in minutes (0 = no end).
const _durations = [0, 15, 30, 45, 60, 90, 120, 150, 180, 240, 300, 360];

/// "1 h 30 min", "45 min", "2 h".
String eventTemplateDurationLabel(AppLocalizations l, int minutes) {
  if (minutes == 0) return l.eventTemplateDurationNone;
  final h = minutes ~/ 60, m = minutes % 60;
  if (h == 0) return l.eventTemplateDurationMinutes(m);
  if (m == 0) return l.eventTemplateDurationHours(h);
  return l.eventTemplateDurationHoursMinutes(h, m);
}

String _timeLabel(int minutes) =>
    DateFormat.Hm().format(DateTime(2000, 1, 1, 0, minutes));

/// One line about [t]: all day, or start time and duration, then the place.
String eventTemplateSummary(AppLocalizations l, EventTemplate t) => [
  if (t.isAllDay)
    l.calendarAllDay
  else ...[
    if (t.startMinutes != null) _timeLabel(t.startMinutes!),
    eventTemplateDurationLabel(l, t.durationMinutes),
  ],
  if (t.location.isNotEmpty) t.location,
].join(' · ');

/// An event made from [t] today (09:00 unless it has a time), to preview
/// its card.
CalendarEventModel eventTemplateSample(EventTemplate t) {
  final now = DateTime.now();
  final start = DateTime(now.year, now.month, now.day, 9);
  return t.applyTo(
    CalendarEventModel(id: 'preview', startTime: start, endTime: start),
    timedAlertMinutes: 0,
  );
}

/// A note swatch saved in one theme, shown as its counterpart in [isDark].
Color _shown(Color color, bool isDark) {
  final from =
      isDark ? AppColors.noteSwatchesLight : AppColors.noteSwatchesDark;
  final to = isDark ? AppColors.noteSwatchesDark : AppColors.noteSwatchesLight;
  final i = from.indexOf(color);
  return i >= 0 ? to[i] : color;
}

/// Editor of a template; resolves to the saved template, or null when
/// dismissed. [template] null creates a new one.
Future<EventTemplate?> showEventTemplateSheet(
  BuildContext context, {
  EventTemplate? template,
}) => showAppSheet<EventTemplate>(
  context,
  isScrollControlled: true,
  builder: (_) => _EventTemplateSheet(template: template),
);

class _EventTemplateSheet extends StatefulWidget {
  const _EventTemplateSheet({this.template});

  final EventTemplate? template;

  @override
  State<_EventTemplateSheet> createState() => _EventTemplateSheetState();
}

class _EventTemplateSheetState extends State<_EventTemplateSheet> {
  late EventTemplate _t;
  late final TextEditingController _name;
  late final TextEditingController _emoji;
  late final TextEditingController _location;
  late final TextEditingController _description;

  @override
  void initState() {
    super.initState();
    _t = widget.template ?? EventTemplate(name: '');
    _name = TextEditingController(text: _t.name);
    _emoji = TextEditingController(text: _t.emoji);
    _location = TextEditingController(text: _t.location);
    _description = TextEditingController(text: _t.description);
    // The card preview follows the name and the place as they are typed.
    _name.addListener(() => setState(() {}));
    _location.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _name.dispose();
    _emoji.dispose();
    _location.dispose();
    _description.dispose();
    super.dispose();
  }

  /// The template with the text fields as typed.
  EventTemplate _current() => _t.copyWith(
    name: _name.text.trim(),
    emoji: _emoji.text.trim(),
    location: _location.text.trim(),
    description: _description.text.trim(),
  );

  void _save() {
    if (_name.text.trim().isEmpty) return;
    Navigator.pop(context, _current());
  }

  /// An event made from the template today, for the card preview.
  CalendarEventModel _sample() {
    final event = eventTemplateSample(_current());
    return event.title.isEmpty
        ? event.copyWith(title: context.l10n.eventTemplateNameHint)
        : event;
  }

  Future<void> _pickTexture() async {
    final picked = await showEventTexturePicker(context, sample: _sample());
    if (picked == null || !mounted) return;
    setState(
      () =>
          _t =
              picked.$1 == null
                  ? _t.copyWith(clearTexture: true)
                  : _t.copyWith(texture: picked.$1),
    );
  }

  Future<void> _pickIcon() async {
    final picked = await showEventIconPicker(context, sample: _sample());
    if (picked == null || !mounted) return;
    setState(
      () =>
          _t =
              picked.$1 == null
                  ? _t.copyWith(clearIcon: true)
                  : _t.copyWith(icon: picked.$1),
    );
  }

  Future<void> _pickStart() async {
    final m = _t.startMinutes ?? 9 * 60;
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: m ~/ 60, minute: m % 60),
    );
    if (picked == null || !mounted) return;
    setState(
      () => _t = _t.copyWith(startMinutes: picked.hour * 60 + picked.minute),
    );
  }

  Future<void> _pickColor() async {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final current = _t.color;
    await showAppSheet<void>(
      context,
      builder:
          (ctx) => Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  ctx.l10n.calendarColor,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: AppSpacing.lg),
                ColorPickerWidget(
                  current:
                      current == null
                          ? Colors.transparent
                          : _shown(current, isDark),
                  isDark: isDark,
                  onPick: (color) {
                    setState(() => _t = _t.copyWith(color: color));
                    Navigator.pop(ctx);
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.format_color_reset_outlined),
                  title: Text(ctx.l10n.calendarColorDefault),
                  selected: current == null,
                  onTap: () {
                    setState(() => _t = _t.copyWith(clearColor: true));
                    Navigator.pop(ctx);
                  },
                ),
              ],
            ),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final sample = _sample();
    final durations = {..._durations, _t.durationMinutes}.toList()..sort();
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.template == null
                  ? l10n.eventTemplatesAdd
                  : l10n.eventTemplatesEdit,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 72,
                  child: TextField(
                    controller: _emoji,
                    textAlign: TextAlign.center,
                    maxLength: 8,
                    decoration: InputDecoration(
                      labelText: l10n.eventTemplateEmoji,
                      counterText: '',
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: TextField(
                    controller: _name,
                    autofocus: widget.template == null,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      labelText: l10n.eventTemplateName,
                      hintText: l10n.eventTemplateNameHint,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.calendarAllDay),
              value: _t.isAllDay,
              onChanged: (v) => setState(() => _t = _t.copyWith(isAllDay: v)),
            ),
            if (!_t.isAllDay) ...[
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.access_time),
                title: Text(l10n.eventTemplateStartTime),
                subtitle: Text(
                  _t.startMinutes == null
                      ? l10n.eventTemplateStartTimeNone
                      : _timeLabel(_t.startMinutes!),
                ),
                trailing:
                    _t.startMinutes == null
                        ? null
                        : IconButton(
                          icon: const Icon(Icons.close),
                          tooltip: l10n.eventTemplateStartTimeClear,
                          onPressed:
                              () => setState(
                                () => _t = _t.copyWith(clearStart: true),
                              ),
                        ),
                onTap: _pickStart,
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.timelapse),
                title: Text(l10n.eventTemplateDuration),
                trailing: DropdownButton<int>(
                  value: _t.durationMinutes,
                  underline: const SizedBox.shrink(),
                  items: [
                    for (final d in durations)
                      DropdownMenuItem(
                        value: d,
                        child: Text(eventTemplateDurationLabel(l10n, d)),
                      ),
                  ],
                  onChanged:
                      (v) =>
                          setState(() => _t = _t.copyWith(durationMinutes: v)),
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.sm),
            TextField(
              controller: _location,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.eventTemplateLocation,
                prefixIcon: const Icon(Icons.place_outlined),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _description,
              textCapitalization: TextCapitalization.sentences,
              minLines: 2,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: l10n.calendarDescriptionHint,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              l10n.eventTemplateCard,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: AppSpacing.sm),
            // The real calendar card, as the event will look in the list.
            IgnorePointer(
              child: CalendarEventListTile(
                event: sample,
                onTap: () {},
                padding: EdgeInsets.zero,
              ),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.palette_outlined),
              title: Text(l10n.eventTemplateBackground),
              subtitle:
                  _t.color == null ? Text(l10n.calendarColorDefault) : null,
              trailing: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: calendarItemStyle(sample, cs).background,
                  shape: BoxShape.circle,
                  border: Border.all(color: cs.outlineVariant),
                ),
              ),
              onTap: _pickColor,
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.texture),
              title: Text(l10n.eventTexture),
              subtitle: Text(eventTextureLabel(l10n, _t.texture)),
              onTap: _pickTexture,
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(eventIconData(_t.icon ?? EventIcon.event)),
              title: Text(l10n.eventIcon),
              subtitle: Text(eventIconLabel(l10n, _t.icon)),
              onTap: _pickIcon,
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(l10n.commonCancel),
                ),
                const SizedBox(width: AppSpacing.sm),
                FilledButton(
                  onPressed: _name.text.trim().isEmpty ? null : _save,
                  child: Text(l10n.commonSave),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
