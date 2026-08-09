import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';
import '../models/project.dart';
import 'scroll_reveal.dart';
import 'section_wrapper.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final cols = AppBreakpoints.isMobile(width)
        ? 1
        : (AppBreakpoints.isTablet(width) ? 2 : (width >= 1300 ? 3 : 2));
    final cardWidth = (width - AppSpacing.pageHPadding(width) * 2 - (cols - 1) * 24) / cols;

    return SectionWrapper(
      id: 'projects',
      title: 'Projects',
      subtitle: 'Things I\'ve built',
      child: Wrap(
        spacing: 24,
        runSpacing: 24,
        children: List.generate(PortfolioData.projects.length, (i) {
          return ScrollReveal(
            id: 'project-$i',
            delay: Duration(milliseconds: i * 100),
            child: SizedBox(
              width: cardWidth.clamp(280, 700),
              child: _ProjectCard(project: PortfolioData.projects[i]),
            ),
          );
        }),
      ),
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final Project project;
  const _ProjectCard({required this.project});

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hover = false;

  Future<void> _open() async {
    final link = widget.project.link;
    if (link == null) return;
    final uri = Uri.parse(link);
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: _open,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          padding: const EdgeInsets.all(28),
          transform: Matrix4.identity()..translate(0.0, _hover ? -8.0 : 0.0),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _hover ? AppColors.primary : AppColors.border),
            boxShadow: _hover
                ? [BoxShadow(color: Colors.black.withOpacity(0.35), blurRadius: 24, offset: const Offset(0, 12))]
                : [],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(widget.project.icon, style: const TextStyle(fontSize: 32)),
                  AnimatedRotation(
                    turns: _hover ? 0.125 : 0,
                    duration: const Duration(milliseconds: 220),
                    child: Icon(Icons.arrow_outward,
                        color: _hover ? AppColors.primary : AppColors.textSecondary),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(widget.project.title, style: AppText.h2.copyWith(fontSize: 20)),
              const SizedBox(height: 10),
              Text(widget.project.description, style: AppText.body),
              const SizedBox(height: 18),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: widget.project.tags
                    .map((t) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceLight,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(t, style: AppText.mono.copyWith(fontSize: 12)),
                        ))
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
