import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/portfolio_data.dart';

class AnimatedNavBar extends StatefulWidget implements PreferredSizeWidget {
  final List<String> sections;
  final ValueChanged<int> onTap;
  final int activeIndex;

  const AnimatedNavBar({
    super.key,
    required this.sections,
    required this.onTap,
    required this.activeIndex,
  });

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  State<AnimatedNavBar> createState() => _AnimatedNavBarState();
}

class _AnimatedNavBarState extends State<AnimatedNavBar> {
  int? _hovered;

  void _openMobileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => _MobileMenuSheet(
        sections: widget.sections,
        activeIndex: widget.activeIndex,
        onTap: (i) {
          Navigator.of(ctx).pop();
          widget.onTap(i);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = AppBreakpoints.isMobile(width);
    // Slightly narrower spacing on tablet-ish widths so the nav items
    // never wrap or overflow before the mobile breakpoint kicks in.
    final isCompactDesktop = AppBreakpoints.isTablet(width);
    final itemHPad = isCompactDesktop ? 10.0 : 16.0;
    final itemFontSize = isCompactDesktop ? 12.0 : 13.0;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      height: 72,
      decoration: BoxDecoration(
        color: AppColors.background.withOpacity(0.85),
        border: const Border(
          bottom: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.pageHPadding(width)),
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                PortfolioData.name.split(' ').first,
                style: AppText.h2.copyWith(fontSize: 20),
              ),
            ],
          ),
          if (!isMobile)
            Row(
              children: List.generate(widget.sections.length, (i) {
                final active = widget.activeIndex == i;
                final hovered = _hovered == i;
                return MouseRegion(
                  onEnter: (_) => setState(() => _hovered = i),
                  onExit: (_) => setState(() => _hovered = null),
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () => widget.onTap(i),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: itemHPad),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 200),
                            style: AppText.label.copyWith(
                              color: active || hovered
                                  ? AppColors.primary
                                  : AppColors.textSecondary,
                              fontSize: itemFontSize,
                            ),
                            child: Text(widget.sections[i].toUpperCase()),
                          ),
                          const SizedBox(height: 6),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            height: 2,
                            width: active || hovered ? 20 : 0,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            )
          else
            _MenuButton(onTap: () => _openMobileMenu(context)),
        ],
      ),
    );
  }
}

/// Animated hamburger icon that morphs into an X-ish glow on tap; opens
/// the mobile section menu.
class _MenuButton extends StatefulWidget {
  final VoidCallback onTap;
  const _MenuButton({required this.onTap});

  @override
  State<_MenuButton> createState() => _MenuButtonState();
}

class _MenuButtonState extends State<_MenuButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: _pressed ? AppColors.surfaceLight : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: _pressed ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Icon(
          Icons.menu_rounded,
          color: _pressed ? AppColors.primary : AppColors.textPrimary,
          size: 22,
        ),
      ),
    );
  }
}

class _MobileMenuSheet extends StatelessWidget {
  final List<String> sections;
  final int activeIndex;
  final ValueChanged<int> onTap;

  const _MobileMenuSheet({
    required this.sections,
    required this.activeIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 12),
            ...List.generate(sections.length, (i) {
              final active = activeIndex == i;
              return InkWell(
                onTap: () => onTap(i),
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                  child: Row(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: active ? AppColors.primary : AppColors.border,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Text(
                        sections[i],
                        style: AppText.body.copyWith(
                          color: active ? AppColors.primary : AppColors.textPrimary,
                          fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }
}
