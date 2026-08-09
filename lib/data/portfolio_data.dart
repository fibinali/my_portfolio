import '../models/project.dart';
import '../models/experience.dart';
import '../models/skill.dart';

/// ================================================================
/// EDIT THIS FILE to plug in your real details. Nothing else in the
/// app needs to change — every section reads from here.
/// ================================================================

class PortfolioData {
  // ---- Identity ----
  static const String name = 'Fibin Ali N';
  static const String roleTitleShort = 'Flutter Developer & Web Pentester';

  // Rotating typed roles shown in the hero section
  static const List<String> typingRoles = [
    'Flutter Developer',
    'Mobile App Builder',
    'Web Penetration Tester',
    'Bug Hunter',
  ];

  // Which of the roles above should show the "security" avatar instead of
  // the "dev" avatar. Anything in typingRoles but not listed here shows
  // the dev avatar. Used by HeroSection to sync the character image with
  // the currently typed role.
  static const List<String> securityRoles = [
    'Web Penetration Tester',
    'Bug Hunter',
  ];

  static const String avatarDevPath = 'assets/images/avatar_dev.png';
  static const String avatarSecurityPath = 'assets/images/avatar_security.png';

  static const String bio =
      'I build cross-platform apps with Flutter and break web applications for '
      'a living (with permission). 1+ year of experience shipping mobile apps '
      'and finding security vulnerabilities before the bad guys do.';

  static const String location = 'India';
  static const String email = 'fibinali2004@gmail.com';
  static const String phone = '+91 00000 00000';

  static const Map<String, String> socials = {
    'GitHub': 'https://github.com/fibinali',
    'LinkedIn': 'https://www.linkedin.com/in/fibin-ali-2a7a16297/',
    'Instagram': 'https://www.instagram.com/fibin_ali__',
    'HackTheBox':
        'https://profile.hackthebox.com/profile/019f2215-ca29-7088-8d2e-474069807159',
  };

  // ---- Stats (About section counters) ----
  static const List<Map<String, String>> stats = [
    {'value': '1+', 'label': 'Years Experience'},
    {'value': '5+', 'label': 'Projects Shipped'},
    {'value': '20+', 'label': 'Vulnerabilities Found'},
    {'value': '3+', 'label': 'Happy Clients'},
  ];

  // ---- Skills ----
  static const List<Skill> skills = [
    Skill(name: 'Flutter / Dart', level: 0.9, category: 'Development'),
    Skill(name: 'REST APIs & Firebase', level: 0.8, category: 'Development'),
    Skill(
      name: 'State Management (Bloc/Riverpod)',
      level: 0.75,
      category: 'Development',
    ),
    Skill(name: 'Git & CI/CD', level: 0.7, category: 'Development'),
    Skill(name: 'Web App Pentesting', level: 0.85, category: 'Security'),
    Skill(name: 'Burp Suite / OWASP ZAP', level: 0.8, category: 'Security'),
    Skill(name: 'OWASP Top 10', level: 0.85, category: 'Security'),
    Skill(name: 'Nmap / Recon', level: 0.7, category: 'Security'),
  ];

  // ---- Experience ----
  static const List<ExperienceItem> experience = [
    ExperienceItem(
      role: 'Flutter Developer',
      org: 'Zoftcares / Freelance',
      period: '2025 — Present',
      description:
          'Building and maintaining cross-platform mobile apps with Flutter, '
          'integrating REST APIs and Firebase, and shipping to Play Store / App Store.',
    ),
    ExperienceItem(
      role: 'Web Application Penetration Tester',
      org: 'Zoftcares / Freelance',
      period: '2025 — Present',
      description:
          'Performing manual and automated security assessments of web apps, '
          'reporting vulnerabilities against the OWASP Top 10, and retesting fixes.',
    ),
  ];

  // ---- Certifications ----
  static const List<String> certifications = [
    // e.g. 'CEH', 'eJPT', 'OSCP'
  ];

  // ---- Projects ----
  static const List<Project> projects = [
    Project(
      title: 'Portfolio App',
      description:
          'This very app — a Flutter web portfolio with smooth animations.',
      tags: ['Flutter', 'Dart', 'Web'],
      icon: '🧩',
    ),
    Project(
      title: 'E-Commerce App',
      description:
          'A full-featured shopping app with product browsing, cart, authentication, and payments.',
      tags: ['Flutter', 'Firebase', 'Provider'],
      icon: '🛒',
    ),
    Project(
      title: 'Web Penetration Testing',
      description:
          'Authorized web security testing to identify vulnerabilities and security risks.',
      tags: ['Web Security', 'Pentesting', 'Burp Suite'],
      icon: '🛡️',
    ),
    Project(
      title: 'Educational Course App',
      description:
          'An interactive learning platform with courses, video lessons, progress tracking, quizzes, and certificates.',
      tags: ['Flutter', 'Firebase', 'Education'],
      icon: '🎓',
    ),
  ];
}
