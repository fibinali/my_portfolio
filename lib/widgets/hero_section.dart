import 'dart:async';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';
import 'hero_character.dart';
import 'cyber_grid_background.dart';

class HeroSection extends StatefulWidget {
  final VoidCallback onViewProjects;
  final VoidCallback onContact;
  const HeroSection({super.key, required this.onViewProjects, required this.onContact});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with TickerProviderStateMixin {
  late final AnimationController _entrance = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..forward();

  String _typed = '';
  int _roleIndex = 0;
  int _charIndex = 0;
  bool _deleting = false;
  Timer? _typeTimer;

  @override
  void initState() {
    super.initState();
    _typeTimer = Timer.periodic(const Duration(milliseconds: 70), _tick);
  }

  void _tick(Timer t) {
    final roles = PortfolioData.typingRoles;
    if (roles.isEmpty) return;
    final current = roles[_roleIndex % roles.length];
    setState(() {
      if (!_deleting) {
        _charIndex++;
        _typed = current.substring(0, _charIndex.clamp(0, current.length));
        if (_charIndex >= current.length) {
          _deleting = true;
          t.cancel();
          Timer(const Duration(milliseconds: 1400), () {
            _typeTimer = Timer.periodic(const Duration(milliseconds: 40), _tick);
          });
        }
      } else {
        _charIndex--;
        _typed = current.substring(0, _charIndex.clamp(0, current.length));
        if (_charIndex <= 0) {
          _deleting = false;
          _roleIndex++;
        }
      }
    });
  }

  @override
  void dispose() {
    _typeTimer?.cancel();
    _entrance.dispose();
    super.dispose();
  }

  /// The role currently being typed (or deleted), used to decide which
  /// avatar image to show — kept in sync via _tick() above.
  String get _currentRole {
    final roles = PortfolioData.typingRoles;
    if (roles.isEmpty) return '';
    return roles[_roleIndex % roles.length];
  }

  /// Swaps between the "security" and "dev" character images to match the
  /// role currently shown in the typing effect.
  String get _currentAvatarPath => PortfolioData.securityRoles.contains(_currentRole)
      ? PortfolioData.avatarSecurityPath
      : PortfolioData.avatarDevPath;

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = AppBreakpoints.isMobile(width);
    final fade = CurvedAnimation(parent: _entrance, curve: Curves.easeOut);
    final slide = Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero)
        .animate(CurvedAnimation(parent: _entrance, curve: Curves.easeOutCubic));

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(gradient: AppColors.heroGradient),
      child: Stack(
        children: [
          const CyberGridBackground(),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.pageHPadding(width),
              vertical: isMobile ? 64 : 120,
            ),
            child: FadeTransition(
              opacity: fade,
              child: SlideTransition(
                position: slide,
                child: isMobile ? _mobileLayout(isMobile, width) : _desktopLayout(isMobile, width),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _mobileLayout(bool isMobile, double width) {
    // Scales with the viewport so very narrow phones (< 360px) don't
    // force an oversized avatar or overflow.
    final avatarWidth = (width * 0.62).clamp(170.0, 260.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        HeroCharacter(imagePath: _currentAvatarPath, width: avatarWidth),
        const SizedBox(height: 28),
        _content(isMobile, width),
      ],
    );
  }

  Widget _desktopLayout(bool isMobile, double width) {
    // Tablet-width windows get a smaller avatar than full desktop so the
    // text column always has room to breathe.
    final avatarWidth = AppBreakpoints.isTablet(width) ? 260.0 : 380.0;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(flex: 3, child: _content(isMobile, width)),
        const SizedBox(width: 32),
        Expanded(
          flex: 2,
          child: Center(
            child: HeroCharacter(imagePath: _currentAvatarPath, width: avatarWidth),
          ),
        ),
      ],
    );
  }

  Widget _content(bool isMobile, double width) {
    // Fluid title size so it scales smoothly instead of jumping between
    // two fixed values — keeps small phones from overflowing.
    final titleSize = isMobile ? (width * 0.105).clamp(28.0, 42.0) : 56.0;
    return Column(
                  crossAxisAlignment:
                      isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                  children: [
                    _pill('👋  Available for freelance & full-time work'),
                    const SizedBox(height: 24),
                    Text('Hi, I\'m', style: AppText.h2.copyWith(color: AppColors.textSecondary)),
                    const SizedBox(height: 4),
                    ShaderMask(
                      shaderCallback: (bounds) => AppColors.accentGradient.createShader(bounds),
                      child: Text(
                        PortfolioData.name,
                        textAlign: isMobile ? TextAlign.center : TextAlign.start,
                        style: AppText.display.copyWith(
                          fontSize: titleSize,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('> ', style: AppText.mono.copyWith(fontSize: isMobile ? 18 : 22)),
                        Text(
                          _typed,
                          style: AppText.mono.copyWith(fontSize: isMobile ? 18 : 22),
                        ),
                        _Cursor(),
                      ],
                    ),
                    const SizedBox(height: 24),
                    ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: isMobile ? double.infinity : 560),
                      child: Text(
                        PortfolioData.bio,
                        textAlign: isMobile ? TextAlign.center : TextAlign.start,
                        style: AppText.body,
                      ),
                    ),
                    const SizedBox(height: 36),
                    Wrap(
                      alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
                      spacing: 16,
                      runSpacing: 16,
                      children: [
                        _PrimaryButton(label: 'View Projects', onTap: widget.onViewProjects),
                        _SecondaryButton(label: 'Contact Me', onTap: widget.onContact),
                      ],
                    ),
                    const SizedBox(height: 40),
                    Wrap(
                      alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
                      spacing: 14,
                      children: PortfolioData.socials.entries
                          .map((e) => _SocialIcon(label: e.key, onTap: () => _openUrl(e.value)))
                          .toList(),
                    ),
      ],
    );
  }

  Widget _pill(String text) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.primary.withOpacity(0.4)),
        ),
        child: Text(text, style: AppText.label.copyWith(color: AppColors.textPrimary)),
      );
}

class _Cursor extends StatefulWidget {
  @override
  State<_Cursor> createState() => _CursorState();
}

class _CursorState extends State<_Cursor> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 600))
        ..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _c,
      child: Container(width: 10, height: 22, color: AppColors.primary),
    );
  }
}

class _PrimaryButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _PrimaryButton({required this.label, required this.onTap});

  @override
  State<_PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<_PrimaryButton> {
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
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 16),
          transform: Matrix4.identity()..scale(_hover ? 1.04 : 1.0),
          decoration: BoxDecoration(
            gradient: AppColors.accentGradient,
            borderRadius: BorderRadius.circular(10),
            boxShadow: _hover
                ? [BoxShadow(color: AppColors.primary.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 8))]
                : [],
          ),
          child: Text(widget.label,
              style: AppText.body.copyWith(color: AppColors.background, fontWeight: FontWeight.w700)),
        ),
      ),
    );
  }
}

class _SecondaryButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _SecondaryButton({required this.label, required this.onTap});

  @override
  State<_SecondaryButton> createState() => _SecondaryButtonState();
}

class _SecondaryButtonState extends State<_SecondaryButton> {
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
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 16),
          decoration: BoxDecoration(
            color: _hover ? AppColors.surfaceLight : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: _hover ? AppColors.primary : AppColors.border),
          ),
          child: Text(widget.label, style: AppText.body.copyWith(color: AppColors.textPrimary)),
        ),
      ),
    );
  }
}

class _SocialIcon extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  const _SocialIcon({required this.label, required this.onTap});

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon> {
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
          transform: Matrix4.identity()..translate(0.0, _hover ? -4.0 : 0.0),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: _hover ? AppColors.primary : AppColors.border),
          ),
          child: Text(widget.label,
              style: AppText.label.copyWith(color: _hover ? AppColors.primary : AppColors.textSecondary)),
        ),
      ),
    );
  }
}
