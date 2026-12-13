import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

enum MkButtonVariant { primary, outline, soft, gold, danger, ghost }

/// Primary action component. Large touch target, clear hierarchy.
class MkButton extends StatefulWidget {
  const MkButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = MkButtonVariant.primary,
    this.expand = true,
    this.loading = false,
    this.height = 52,
    this.trailingIcon,
    this.showProgress = false,
  });

  final String label;
  /// With [showProgress], an async callback shows a spinner until it completes
  /// and extra taps are ignored. Leave it off for callbacks that open a route.
  final FutureOr<void> Function()? onPressed;
  final IconData? icon;
  final IconData? trailingIcon;
  final MkButtonVariant variant;
  final bool expand;
  final bool loading;
  final double height;
  final bool showProgress;

  @override
  State<MkButton> createState() => _MkButtonState();
}

class _MkButtonState extends State<MkButton> {
  bool _busy = false;

  Future<void> _press() async {
    final result = widget.onPressed?.call();
    if (!widget.showProgress || result is! Future) return;
    setState(() => _busy = true);
    try {
      await result;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final (bg, fg, border) = switch (widget.variant) {
      MkButtonVariant.primary => (
<<<<<<< HEAD
        AppColors.primary,
        Colors.white,
        Colors.transparent,
      ),
=======
          AppColors.primaryDark,
          Colors.white,
          Colors.transparent,
        ),
>>>>>>> 563c58f (ui improved)
      MkButtonVariant.outline => (
        Colors.transparent,
        AppColors.primaryDark,
        AppColors.line,
      ),
      MkButtonVariant.soft => (
        AppColors.primarySoft,
        AppColors.primaryDark,
        Colors.transparent,
      ),
      MkButtonVariant.gold => (
        AppColors.accent,
        const Color(0xFF3B2A02),
        Colors.transparent,
      ),
      MkButtonVariant.danger => (
        AppColors.dangerSoft,
        AppColors.danger,
        Colors.transparent,
      ),
      MkButtonVariant.ghost => (
        Colors.transparent,
        AppColors.inkSoft,
        Colors.transparent,
      ),
    };

    final busy = widget.loading || _busy;
    final enabled = widget.onPressed != null && !busy;

    final child = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
      children: [
        if (busy)
          SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2.2, color: fg),
          )
        else if (widget.icon != null) ...[
          Icon(widget.icon, size: 19, color: enabled ? fg : fg.withValues(alpha: 0.5)),
          const SizedBox(width: AppSpacing.sm),
        ],
        Flexible(
          child: Text(
            widget.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.button.copyWith(
              color: enabled ? fg : fg.withValues(alpha: 0.45),
            ),
          ),
        ),
        if (widget.trailingIcon != null) ...[
          const SizedBox(width: AppSpacing.sm),
<<<<<<< Updated upstream
          Icon(
            trailingIcon,
            size: 19,
            color: enabled ? fg : fg.withValues(alpha: 0.5),
          ),
=======
          Icon(widget.trailingIcon, size: 19, color: enabled ? fg : fg.withValues(alpha: 0.5)),
>>>>>>> Stashed changes
        ],
      ],
    );

    return Padding(
      padding: EdgeInsets.zero,
      child: Material(
        color: enabled || busy ? bg : bg.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: InkWell(
          onTap: enabled ? _press : null,
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: Container(
            height: widget.height,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: border, width: 1.4),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Compact circular icon button used in headers and on cards.
class MkIconButton extends StatelessWidget {
  const MkIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.background = AppColors.surface,
    this.foreground = AppColors.ink,
    this.size = 44,
    this.badgeCount,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback onTap;
  final Color background;
  final Color foreground;
  final double size;
  final int? badgeCount;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final button = Material(
      color: background,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Icon(icon, size: size * 0.46, color: foreground),
              if (badgeCount != null && badgeCount! > 0)
                Positioned(
                  top: size * 0.18,
                  right: size * 0.18,
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    constraints: const BoxConstraints(
                      minWidth: 15,
                      minHeight: 15,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                    child: Text(
                      badgeCount! > 9 ? '9+' : '$badgeCount',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 8,
                        height: 1.1,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF3B2A02),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
    if (tooltip == null) return button;
    return Tooltip(message: tooltip!, child: button);
  }
}
