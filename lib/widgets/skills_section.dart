import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';
import '../models/skill.dart';
import 'scroll_reveal.dart';
import 'section_wrapper.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final dev = PortfolioData.skills.where((s) => s.category == 'Development').toList();
    final sec = PortfolioData.skills.where((s) => s.category == 'Security').toList();

    return SectionWrapper(
      id: 'skills',
      title: 'Skills & Tools',
      subtitle: 'What I work with',
      background: AppColors.surface.withOpacity(0.3),
      // NOTE: the old version decided column-vs-row using the global
      // AppBreakpoints.isMobile (width < 700) check. That's fine for the
      // nav bar, but on a real "in-between" window (~800–1000px — common
      // for a laptop browser or split-screen) it kept forcing the 2-column
      // layout even when there wasn't actually enough room, so the right
      // column ("Security / Pentesting") spilled off-screen and forced
      // horizontal scrolling.
      //
      // Fix: use LayoutBuilder to check the REAL width this widget was
      // given (after the section's own padding is already applied), and
      // only show two columns if there's genuinely enough space for both
      // (~640px — two ~300px columns plus the gap). This can't overflow
      // at any window size, and also fixes the earlier
      // Expanded-in-unbounded-height bug on mobile since the single
      // column branch is a plain stretched Column, not Expanded.
      child: LayoutBuilder(
        builder: (context, constraints) {
          final stack = constraints.maxWidth < 640;
          if (stack) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _SkillGroup(title: '📱  Development', skills: dev, offset: 0),
                const SizedBox(height: 40),
                _SkillGroup(title: '🛡️  Security / Pentesting', skills: sec, offset: dev.length),
              ],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _SkillGroup(title: '📱  Development', skills: dev, offset: 0)),
              const SizedBox(width: 40),
              Expanded(
                child: _SkillGroup(
                  title: '🛡️  Security / Pentesting',
                  skills: sec,
                  offset: dev.length,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SkillGroup extends StatelessWidget {
  final String title;
  final List<Skill> skills;
  final int offset;
  const _SkillGroup({required this.title, required this.skills, required this.offset});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppText.h2.copyWith(fontSize: 20)),
        const SizedBox(height: 24),
        ...List.generate(skills.length, (i) {
          return ScrollReveal(
            id: 'skill-${offset + i}',
            delay: Duration(milliseconds: i * 100),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: _SkillBar(skill: skills[i]),
            ),
          );
        }),
      ],
    );
  }
}

class _SkillBar extends StatefulWidget {
  final Skill skill;
  const _SkillBar({required this.skill});

  @override
  State<_SkillBar> createState() => _SkillBarState();
}

class _SkillBarState extends State<_SkillBar> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..forward();
  late final Animation<double> _anim =
      Tween<double>(begin: 0, end: widget.skill.level).animate(CurvedAnimation(parent: _c, curve: Curves.easeOutCubic));

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                widget.skill.name,
                style: AppText.body.copyWith(color: AppColors.textPrimary),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 12),
            AnimatedBuilder(
              animation: _anim,
              builder: (_, __) => Text('${(_anim.value * 100).round()}%', style: AppText.mono.copyWith(fontSize: 13)),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: SizedBox(
            width: double.infinity,
            height: 8,
            child: Container(
              color: AppColors.surfaceLight,
              child: AnimatedBuilder(
                animation: _anim,
                builder: (context, _) => FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: _anim.value,
                  child: Container(decoration: const BoxDecoration(gradient: AppColors.accentGradient)),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
