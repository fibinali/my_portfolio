import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'widgets/animated_nav_bar.dart';
import 'widgets/hero_section.dart';
import 'widgets/about_section.dart';
import 'widgets/skills_section.dart';
import 'widgets/projects_section.dart';
import 'widgets/experience_section.dart';
import 'widgets/contact_section.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fibin\'s Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          surface: AppColors.surface,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final List<String> _sections = ['Home', 'About', 'Skills', 'Projects', 'Experience', 'Contact'];
  final Map<int, GlobalKey> _keys = {};
  int _activeIndex = 0;

  @override
  void initState() {
    super.initState();
    for (var i = 0; i < _sections.length; i++) {
      _keys[i] = GlobalKey();
    }
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    // Roughly determine which section is currently in view for nav highlighting.
    double closest = double.infinity;
    int best = _activeIndex;
    for (var i = 0; i < _sections.length; i++) {
      final ctx = _keys[i]?.currentContext;
      if (ctx == null) continue;
      final box = ctx.findRenderObject() as RenderBox?;
      if (box == null) continue;
      final position = box.localToGlobal(Offset.zero).dy;
      final distance = (position - 100).abs();
      if (position <= 150 && distance < closest) {
        closest = distance;
        best = i;
      }
    }
    if (best != _activeIndex) {
      setState(() => _activeIndex = best);
    }
  }

  void _scrollToSection(int index) {
    final ctx = _keys[index]?.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AnimatedNavBar(
        sections: _sections,
        activeIndex: _activeIndex,
        onTap: _scrollToSection,
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            KeyedSubtree(
              key: _keys[0],
              child: HeroSection(
                onViewProjects: () => _scrollToSection(3),
                onContact: () => _scrollToSection(5),
              ),
            ),
            KeyedSubtree(key: _keys[1], child: const AboutSection()),
            KeyedSubtree(key: _keys[2], child: const SkillsSection()),
            KeyedSubtree(key: _keys[3], child: const ProjectsSection()),
            KeyedSubtree(key: _keys[4], child: const ExperienceSection()),
            KeyedSubtree(key: _keys[5], child: const ContactSection()),
          ],
        ),
      ),
    );
  }
}
