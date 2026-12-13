import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/mk_alert.dart';
import '../widgets/mk_button.dart';

/// Pushes a full-screen route with the app's standard transition.
Future<T?> pushScreen<T>(BuildContext context, Widget screen) {
  return Navigator.of(context)
      .push<T>(MaterialPageRoute<T>(builder: (_) => screen));
}

/// Lightweight feedback helpers, kept consistent across every screen.
void showAppSnack(
  BuildContext context,
  String message, {
  IconData icon = Icons.check_circle_rounded,
  bool isError = false,
}) {
  // Errors need attention and must show above bottom sheets.
  if (isError) {
    unawaited(showAlert(context, type: MkAlertType.error, title: message));
    return;
  }
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        backgroundColor: AppColors.primaryDeep,
        duration: const Duration(seconds: 3),
        content: Row(
          children: [
            Icon(icon, color: Colors.white, size: 19),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                message,
                style: AppText.body.copyWith(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
}

Future<T?> showAppSheet<T>(
  BuildContext context, {
  required Widget child,
  bool isScrollControlled = true,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: isScrollControlled,
    useSafeArea: true,
    backgroundColor: AppColors.surface,
    barrierColor: AppColors.ink.withValues(alpha: 0.38),
    builder: (context) => child,
  );
}

Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  String confirmLabel = 'Sawa',
  String cancelLabel = 'Ghairi',
  bool destructive = false,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => MkAlert(
      type: destructive ? MkAlertType.warning : MkAlertType.info,
      title: title,
      message: message,
      actions: [
        MkButton(
          label: confirmLabel,
          variant:
              destructive ? MkButtonVariant.danger : MkButtonVariant.primary,
          onPressed: () => Navigator.pop(context, true),
<<<<<<< Updated upstream
          style: TextButton.styleFrom(
            foregroundColor: destructive
                ? AppColors.danger
                : AppColors.primaryDark,
          ),
          child: Text(confirmLabel),
=======
        ),
        const SizedBox(height: AppSpacing.sm),
        MkButton(
          label: cancelLabel,
          variant: MkButtonVariant.ghost,
          onPressed: () => Navigator.pop(context, false),
>>>>>>> Stashed changes
        ),
      ],
    ),
  );
  return result ?? false;
}

/// Adds a soft top drag handle used by bottom sheets.
class SheetHandle extends StatelessWidget {
  const SheetHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 44,
        height: 5,
        margin: const EdgeInsets.only(top: AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.line,
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
      ),
    );
  }
}

/// Consistent sheet header with title, optional subtitle and close action.
class SheetHeader extends StatelessWidget {
  const SheetHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppText.h2),
              if (subtitle != null) ...[
                const SizedBox(height: 2),
                Text(subtitle!, style: AppText.small),
              ],
            ],
          ),
        ),
        ?trailing,
      ],
    );
  }
}

/// Puts a number on the clipboard so the farmer can dial it.
Future<void> copyPhone(
  BuildContext context, {
  required String name,
  required String phone,
}) async {
  unawaited(Clipboard.setData(ClipboardData(text: phone)));
  await showAlert(
    context,
    type: MkAlertType.success,
    title: 'Namba imenakiliwa',
    message: '$name: $phone. Fungua simu yako upige.',
  );
}
