import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// Read-only star rating display. Yellow stars, no fake review counts.
class StarRow extends StatelessWidget {
  const StarRow({super.key, required this.value, this.count, this.size = 14});

  final double value;
  final int? count;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star_rounded, size: size + 2, color: AppColors.star),
        const SizedBox(width: 3),
        Text(
          value <= 0 ? '-' : value.toStringAsFixed(1),
          style: theme.textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        if (count != null && count! > 0)
          Text(
            ' ($count)',
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}

/// Interactive 1 to 5 star input used in the rating sheet.
class StarInput extends StatelessWidget {
  const StarInput({
    super.key,
    required this.value,
    required this.onChanged,
    this.size = 36,
  });

  final int value;
  final ValueChanged<int> onChanged;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(5, (i) {
        final selected = i < value;
        return IconButton(
          visualDensity: VisualDensity.comfortable,
          onPressed: () => onChanged(i + 1),
          icon: Icon(
            selected ? Icons.star_rounded : Icons.star_outline_rounded,
            size: size,
            color: selected ? AppColors.star : Theme.of(context).unselectedWidgetColor,
          ),
        );
      }),
    );
  }
}
