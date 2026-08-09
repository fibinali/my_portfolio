import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'scroll_reveal.dart';

/// Common padding + heading treatment shared by every section.
class SectionWrapper extends StatelessWidget {
  final String id;
  final String title;
  final String subtitle;
  final Widget child;
  final Color? background;

  const SectionWrapper({
    super.key,
    required this.id,
    required this.title,
    required this.subtitle,
    required this.child,
    this.background,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Container(
      width: double.infinity,
      color: background,
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.pageHPadding(width),
        vertical: 80,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ScrollReveal(
            id: '$id-title',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(subtitle.toUpperCase(),
                    style: AppText.label.copyWith(color: AppColors.primary)),
                const SizedBox(height: 8),
                Text(title, style: AppText.h1.copyWith(fontSize: 34)),
              ],
            ),
          ),
          const SizedBox(height: 40),
          child,
        ],
      ),
    );
  }
}
