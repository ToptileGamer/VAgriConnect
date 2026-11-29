import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';

/// Tone of a status: drives chip and banner colours.
enum StatusTone { neutral, warning, positive, negative, info }

/// Tone for InfoBanner.
enum InfoTone { warning, danger, success, info }

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.label, this.tone = StatusTone.neutral});

  final String label;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    final colors = switch (tone) {
      StatusTone.warning => (AppColors.warning, AppColors.warningContainer, AppColors.warning),
      StatusTone.positive => (AppColors.success, AppColors.successContainer, AppColors.success),
      StatusTone.negative => (AppColors.destructive, AppColors.destructiveContainer, AppColors.destructive),
      StatusTone.info => (Theme.of(context).colorScheme.primary, const Color(0xFFE2F3E7), Theme.of(context).colorScheme.primary),
      StatusTone.neutral => (AppColors.neutral, AppColors.neutralContainer, AppColors.neutral),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: ShapeDecoration(
        color: colors.$2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      child: Text(
        label.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: colors.$1),
      ),
    );
  }
}

/// Small informational banner, used for weather advice, refund notices,
/// out-of-radius warnings. No colour gradients, just a flat tinted block.
class InfoBanner extends StatelessWidget {
  const InfoBanner({
    super.key,
    required this.text,
    this.tone = InfoTone.info,
    this.icon,
    this.trailing,
    this.child,
  });

  final String text;
  final InfoTone tone;
  final IconData? icon;
  final Widget? trailing;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = switch (tone) {
      InfoTone.warning => (AppColors.warning, AppColors.warningContainer),
      InfoTone.danger => (AppColors.destructive, AppColors.destructiveContainer),
      InfoTone.success => (AppColors.success, AppColors.successContainer),
      InfoTone.info => (const Color(0xFF1B4B33), AppColors.successContainer),
    };
    final iconColor = switch (tone) {
      InfoTone.warning => AppColors.warning,
      InfoTone.danger => AppColors.destructive,
      InfoTone.success => AppColors.success,
      InfoTone.info => const Color(0xFF1B4B33),
    };

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: ShapeDecoration(
        color: colors.$2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.controlRadius)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 20, color: iconColor),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: child ??
                Text(
                  text,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.$1,
                    height: 1.4,
                  ),
                ),
          ),
          if (trailing != null) ...[const SizedBox(width: 8), trailing!],
        ],
      ),
    );
  }
}

/// Section header: title left, optional action right.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: theme.textTheme.titleMedium,
            ),
          ),
          if (actionLabel != null && onAction != null)
            TextButton(
              onPressed: onAction,
              style: TextButton.styleFrom(
                minimumSize: const Size(48, 36),
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
              child: Text(actionLabel!),
            ),
        ],
      ),
    );
  }
}

/// Empty state with icon, title and short explanation. Copy is factual,
/// never promotional.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 44, color: theme.colorScheme.outline),
            const SizedBox(height: 14),
            Text(
              title,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              message,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 16),
              FilledButton.tonal(
                onPressed: onAction,
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Horizontal divider with a clear label, kept subtle.
class DividerLabel extends StatelessWidget {
  const DividerLabel({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        const Expanded(child: Divider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}

class KeyValueRow extends StatelessWidget {
  const KeyValueRow({
    super.key,
    required this.label,
    required this.value,
    this.valueStyle,
    this.strong,
  });

  final String label;
  final String value;
  final TextStyle? valueStyle;
  final bool? strong;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isStrong = strong ?? false;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment:
            value.length > 24 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            value,
            style: valueStyle ??
                theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: isStrong ? FontWeight.w700 : FontWeight.w500,
                ),
            textAlign: TextAlign.end,
          ),
        ],
      ),
    );
  }
}
