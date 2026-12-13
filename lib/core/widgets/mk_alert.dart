import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'mk_button.dart';

enum MkAlertType { success, error, warning, info }

/// Minimum time a loading dialog stays up so the feedback is readable.
///
/// Work is local today; a real network call simply takes its own time.
const kActionDelay = Duration(milliseconds: 500);

/// Centred alert card with an animated status icon.
class MkAlert extends StatelessWidget {
  const MkAlert({
    super.key,
    required this.type,
    required this.title,
    this.message,
    this.actions,
  });

  final MkAlertType type;
  final String title;
  final String? message;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    final (icon, color, background) = switch (type) {
      MkAlertType.success => (
          Icons.check_rounded,
          AppColors.success,
          AppColors.successSoft,
        ),
      MkAlertType.error => (
          Icons.close_rounded,
          AppColors.danger,
          AppColors.dangerSoft,
        ),
      MkAlertType.warning => (
          Icons.priority_high_rounded,
          const Color(0xFF8A6205),
          AppColors.accentSoft,
        ),
      MkAlertType.info => (
          Icons.info_outline_rounded,
          AppColors.info,
          AppColors.infoSoft,
        ),
    };
    final still = MediaQuery.of(context).disableAnimations;

    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 340),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(begin: still ? 1.0 : 0.4, end: 1.0),
                duration: const Duration(milliseconds: 360),
                curve: Curves.easeOutBack,
                builder: (context, scale, child) =>
                    Transform.scale(scale: scale, child: child),
                child: CircleAvatar(
                  radius: 32,
                  backgroundColor: background,
                  child: Icon(icon, size: 36, color: color),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(title, style: AppText.h2, textAlign: TextAlign.center),
              if (message != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(message!, style: AppText.body, textAlign: TextAlign.center),
              ],
              const SizedBox(height: AppSpacing.xl),
              ...?actions,
            ],
          ),
        ),
      ),
    );
  }
}

/// Shows a result alert. Success alerts also close themselves.
Future<void> showAlert(
  BuildContext context, {
  required MkAlertType type,
  required String title,
  String? message,
}) async {
  Timer? timer;
  await showDialog<void>(
    context: context,
    builder: (dialogContext) {
      void close() => Navigator.of(dialogContext).pop();
      if (type == MkAlertType.success) {
        timer ??= Timer(const Duration(milliseconds: 1800), () {
          if (dialogContext.mounted &&
              (ModalRoute.of(dialogContext)?.isCurrent ?? false)) {
            close();
          }
        });
      }
      return MkAlert(
        type: type,
        title: title,
        message: message,
        actions: [MkButton(label: 'Sawa', onPressed: close)],
      );
    },
  );
  timer?.cancel();
}

/// Loading dialog, then [action], then a success or error alert.
///
/// Returns `true` when [action] completed. It works even if the widget that
/// started it is removed by the action itself (for example a deleted row).
Future<bool> runAction(
  BuildContext context, {
  required FutureOr<void> Function() action,
  required String success,
  String? message,
  String loading = 'Inahifadhi…',
}) async {
  final navigator = Navigator.of(context, rootNavigator: true);
  unawaited(
    showDialog<void>(
      context: navigator.context,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: Dialog(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(
                  width: 28,
                  height: 28,
                  child: CircularProgressIndicator(strokeWidth: 3),
                ),
                const SizedBox(width: AppSpacing.lg),
                Flexible(child: Text(loading, style: AppText.bodyStrong)),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  var ok = true;
  try {
    await Future<void>.delayed(kActionDelay);
    await action();
  } on Object catch (error) {
    debugPrint('Action failed: $error');
    ok = false;
  }
  if (!navigator.mounted) return ok;
  navigator.pop();
  await showAlert(
    navigator.context,
    type: ok ? MkAlertType.success : MkAlertType.error,
    title: ok ? success : 'Haikufanikiwa',
    message: ok ? message : 'Jaribu tena baada ya muda.',
  );
  return ok;
}
