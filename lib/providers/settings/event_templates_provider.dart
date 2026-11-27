// Taskenda — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../l10n/l10n.dart';
import '../../models/event_template.dart';
import '../core_providers.dart';

const _kEventTemplatesKey = 'event_templates';

/// The event templates (Settings › Calendar), in the order shown, saved as
/// JSON in SharedPreferences and synced with the account as a preference
/// (`eventTemplates`). Until the user changes them they are
/// [defaultEventTemplates], in the UI language at startup.
class EventTemplatesNotifier extends Notifier<List<EventTemplate>> {
  @override
  List<EventTemplate> build() {
    final raw = ref
        .watch(sharedPreferencesProvider)
        .getString(_kEventTemplatesKey);
    final stored = raw == null ? null : EventTemplate.listFromJson(raw);
    return List.unmodifiable(stored ?? defaultEventTemplates(currentL10n()));
  }

  void _set(List<EventTemplate> templates) {
    state = List.unmodifiable(templates);
    ref
        .read(sharedPreferencesProvider)
        .setString(_kEventTemplatesKey, EventTemplate.listToJson(templates));
  }

  /// Adds [template], or replaces the one with its id in place.
  void save(EventTemplate template) {
    final i = state.indexWhere((t) => t.id == template.id);
    _set(
      i < 0
          ? [...state, template]
          : [...state.sublist(0, i), template, ...state.sublist(i + 1)],
    );
  }

  void remove(String id) => _set([
    for (final t in state)
      if (t.id != id) t,
  ]);

  /// Moves the template at [oldIndex] to [newIndex] (its index once moved).
  void reorder(int oldIndex, int newIndex) {
    final list = [...state];
    list.insert(newIndex, list.removeAt(oldIndex));
    _set(list);
  }

  /// Back to [defaultEventTemplates], in the current UI language.
  void resetToDefaults() {
    ref.read(sharedPreferencesProvider).remove(_kEventTemplatesKey);
    state = List.unmodifiable(defaultEventTemplates(currentL10n()));
  }

  /// Applies templates read from a backup or from the account; an invalid
  /// value is ignored, the same value changes nothing.
  void restoreJson(String raw) {
    final templates = EventTemplate.listFromJson(raw);
    if (templates == null) return;
    if (EventTemplate.listToJson(templates) ==
        EventTemplate.listToJson(state)) {
      return;
    }
    _set(templates);
  }
}

final eventTemplatesProvider =
    NotifierProvider<EventTemplatesNotifier, List<EventTemplate>>(
      EventTemplatesNotifier.new,
    );
