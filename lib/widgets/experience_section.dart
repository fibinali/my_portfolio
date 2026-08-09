import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';
import 'scroll_reveal.dart';
import 'section_wrapper.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = AppBreakpoints.isMobile(width);

    return SectionWrapper(
      id: 'experience',
      title: 'Experience',
      subtitle: 'Where I\'ve worked',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(PortfolioData.experience.length, (i) {
          final e = PortfolioData.experience[i];
          final isLast = i == PortfolioData.experience.length - 1;
          return ScrollReveal(
            id: 'exp-$i',
            delay: Duration(milliseconds: i * 120),
            beginOffset: const Offset(-0.05, 0),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      Container(
                        width: 14,
                        height: 14,
                        margin: const EdgeInsets.only(top: 6),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppColors.accentGradient,
                        ),
                      ),
                      if (!isLast)
                        Expanded(
                          child: Container(
                            width: 2,
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            color: AppColors.border,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 36),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Flex(
                            direction: isMobile ? Axis.vertical : Axis.horizontal,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(e.role, style: AppText.h2.copyWith(fontSize: 20)),
                              if (!isMobile) const SizedBox(width: 12),
                              Text('@ ${e.org}',
                                  style: AppText.body.copyWith(color: AppColors.primary)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(e.period, style: AppText.mono.copyWith(fontSize: 13)),
                          const SizedBox(height: 10),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 640),
                            child: Text(e.description, style: AppText.body),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
