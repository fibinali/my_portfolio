import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';
import 'scroll_reveal.dart';
import 'section_wrapper.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = AppBreakpoints.isMobile(width);

    return SectionWrapper(
      id: 'about',
      title: 'About Me',
      subtitle: 'A quick introduction',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ScrollReveal(
            id: 'about-bio',
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Text(PortfolioData.bio, style: AppText.body.copyWith(fontSize: 17)),
            ),
          ),
          const SizedBox(height: 48),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            children: List.generate(PortfolioData.stats.length, (i) {
              final s = PortfolioData.stats[i];
              return ScrollReveal(
                id: 'stat-$i',
                delay: Duration(milliseconds: i * 120),
                child: _StatCard(
                  value: s['value']!,
                  label: s['label']!,
                  width: isMobile ? (width - 60) / 2 : 220,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatefulWidget {
  final String value;
  final String label;
  final double width;
  const _StatCard({required this.value, required this.label, required this.width});

  @override
  State<_StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<_StatCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: widget.width,
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
        transform: Matrix4.identity()..translate(0.0, _hover ? -6.0 : 0.0),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _hover ? AppColors.primary : AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ShaderMask(
              shaderCallback: (b) => AppColors.accentGradient.createShader(b),
              child: Text(widget.value,
                  style: AppText.h1.copyWith(color: Colors.white, fontSize: 32)),
            ),
            const SizedBox(height: 6),
            Text(widget.label, style: AppText.label),
          ],
        ),
      ),
    );
  }
}
