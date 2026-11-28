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
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../l10n/l10n.dart';
import '../../providers/settings/data_actions.dart';
import '../../utils/data_export_service.dart';
import '../../widgets/shared/error_feedback.dart';

/// Lets the user pick an `.ics` file and imports its events into an
/// imported calendar (see `DataActions.importIcs`), then reports the result
/// in a SnackBar on [context] (from Settings › Backup and data and from the
/// Calendars section).
Future<void> importIcsFromFile(BuildContext context, WidgetRef ref) async {
  final content = await DataExportService.pickIcsContent();
  if (content == null || !context.mounted) return;

  final l10n = context.l10n;
  final messenger = ScaffoldMessenger.of(context);
  void showSnack(String message, {int seconds = 3}) => messenger.showSnackBar(
    SnackBar(content: Text(message), duration: Duration(seconds: seconds)),
  );

  final result = ref.read(dataActionsProvider).importIcs(content);
  if (result.count == 0) {
    showSnack(l10n.settingsNoEventsInFile);
    return;
  }
  notifyOnError(result.saved, context);
  final imported = l10n.settingsIcsImported(result.count);
  showSnack(
    result.approximated == 0
        ? imported
        : '$imported ${l10n.settingsIcsApproximated(result.approximated)}',
    seconds: result.approximated == 0 ? 3 : 8,
  );
}
