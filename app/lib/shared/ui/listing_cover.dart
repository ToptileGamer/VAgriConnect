import 'package:flutter/material.dart';

/// Branded placeholder visual used instead of photos. It renders a flat
/// category colour, a large category icon and the provider initials, so the
/// app ships with no AI-generated or stock imagery.
class ListingCover extends StatelessWidget {
  const ListingCover({
    super.key,
    required this.background,
    required this.icon,
    required this.title,
    this.height = 96,
    this.width,
  });

  final Color background;
  final IconData icon;
  final String title;
  final double height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final initials = title
        .split(RegExp(r'[\s-]+'))
        .where((w) => w.isNotEmpty)
        .take(2)
        .map((w) => w[0].toUpperCase())
        .join();

    return Container(
      height: height,
      width: width,
      color: background,
      alignment: Alignment.center,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: -12,
            bottom: -18,
            child: Icon(
              icon,
              size: 92,
              color: Colors.white.withValues(alpha: 0.35),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 26, color: scheme.primary),
              const SizedBox(height: 4),
              Text(
                initials,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
