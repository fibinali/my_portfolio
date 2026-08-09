import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';
import 'scroll_reveal.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  Future<void> _openMail() async {
    final uri = Uri(scheme: 'mailto', path: PortfolioData.email);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = AppBreakpoints.isMobile(width);

    return Container(
      width: double.infinity,
      color: AppColors.surface,
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.pageHPadding(width),
        vertical: 90,
      ),
      child: Column(
        children: [
          ScrollReveal(
            id: 'contact',
            child: Column(
              children: [
                Text('LET\'S CONNECT', style: AppText.label.copyWith(color: AppColors.primary)),
                const SizedBox(height: 8),
                Text(
                  'Got a project or a vulnerability\nto report? 👀',
                  textAlign: TextAlign.center,
                  style: AppText.h1.copyWith(fontSize: isMobile ? 28 : 38),
                ),
                const SizedBox(height: 20),
                Text(
                  'I\'m open to freelance work, full-time roles, and interesting security research.',
                  textAlign: TextAlign.center,
                  style: AppText.body,
                ),
                const SizedBox(height: 36),
                _EmailButton(onTap: _openMail),
                const SizedBox(height: 40),
                Wrap(
                  spacing: 14,
                  alignment: WrapAlignment.center,
                  children: PortfolioData.socials.entries
                      .map((e) => TextButton(
                            onPressed: () => _openUrl(e.value),
                            child: Text(e.key,
                                style: AppText.body.copyWith(color: AppColors.textSecondary)),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 60),
          Divider(color: AppColors.border),
          const SizedBox(height: 20),
          Text(
            '© ${DateTime.now().year} ${PortfolioData.name}. Built with Flutter.',
            style: AppText.label.copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _EmailButton extends StatefulWidget {
  final VoidCallback onTap;
  const _EmailButton({required this.onTap});

  @override
  State<_EmailButton> createState() => _EmailButtonState();
}

class _EmailButtonState extends State<_EmailButton> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
          transform: Matrix4.identity()..scale(_hover ? 1.05 : 1.0),
          decoration: BoxDecoration(
            gradient: AppColors.accentGradient,
            borderRadius: BorderRadius.circular(12),
            boxShadow: _hover
                ? [BoxShadow(color: AppColors.primary.withOpacity(0.45), blurRadius: 24, offset: const Offset(0, 10))]
                : [],
          ),
          child: Text(PortfolioData.email,
              style: AppText.body.copyWith(color: AppColors.background, fontWeight: FontWeight.w700)),
        ),
      ),
    );
  }
}
