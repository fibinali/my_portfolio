import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Displays the character illustration with:
/// - fade + scale entrance
/// - a continuous gentle float
/// - layered pulsing glow that's shaped as an ellipse matching the
///   portrait's own aspect ratio (not a generic circle), sized off the
///   widget's actual width so it scales correctly at every breakpoint
/// - a slowly rotating soft aura ring, echoing the hologram panels in
///   the artwork itself
class HeroCharacter extends StatefulWidget {
  final String imagePath;
  final double width;

  /// Width / height of the source image. Defaults to the current
  /// avatar's own ratio (1024 x 1536). Update if you swap in an image
  /// with different proportions.
  final double imageAspectRatio;

  const HeroCharacter({
    super.key,
    required this.imagePath,
    this.width = 340,
    this.imageAspectRatio = 1024 / 1536,
  });

  @override
  State<HeroCharacter> createState() => _HeroCharacterState();
}

class _HeroCharacterState extends State<HeroCharacter>
    with TickerProviderStateMixin {
  late final AnimationController _entrance = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..forward();
  late final Animation<double> _fade =
      CurvedAnimation(parent: _entrance, curve: Curves.easeOut);
  late final Animation<double> _scale =
      CurvedAnimation(parent: _entrance, curve: Curves.easeOutBack);

  late final AnimationController _float = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  )..repeat(reverse: true);
  late final Animation<double> _floatAnim = Tween<double>(begin: -8, end: 8)
      .animate(CurvedAnimation(parent: _float, curve: Curves.easeInOut));

  late final AnimationController _pulseA = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  )..repeat(reverse: true);
  late final Animation<double> _pulseAnimA = Tween<double>(begin: 0.85, end: 1.1)
      .animate(CurvedAnimation(parent: _pulseA, curve: Curves.easeInOut));

  late final AnimationController _pulseB = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3000),
  )..repeat(reverse: true);
  late final Animation<double> _pulseAnimB = Tween<double>(begin: 0.9, end: 1.12)
      .animate(CurvedAnimation(parent: _pulseB, curve: Curves.easeInOut));

  late final AnimationController _rotate = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 14),
  )..repeat();

  @override
  void dispose() {
    _entrance.dispose();
    _float.dispose();
    _pulseA.dispose();
    _pulseB.dispose();
    _rotate.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = widget.width;
    final h = w / widget.imageAspectRatio; // matches the actual image's proportions

    return AnimatedBuilder(
      animation: Listenable.merge([_entrance, _float, _pulseA, _pulseB, _rotate]),
      builder: (context, _) {
        return Opacity(
          opacity: _fade.value,
          child: Transform.translate(
            offset: Offset(0, _floatAnim.value),
            child: Transform.scale(
              scale: _scale.value,
              child: SizedBox(
                width: w,
                height: h,
                child: Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    // Slowly rotating soft aura ring — sized off the
                    // shorter dimension so it stays a clean loop rather
                    // than a squashed oval.
                    Transform.rotate(
                      angle: _rotate.value * 2 * pi,
                      child: Container(
                        width: w * 1.1,
                        height: w * 1.1,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: SweepGradient(
                            colors: [
                              AppColors.primary.withOpacity(0.0),
                              AppColors.primary.withOpacity(0.22),
                              AppColors.secondary.withOpacity(0.0),
                              AppColors.secondary.withOpacity(0.18),
                              AppColors.primary.withOpacity(0.0),
                            ],
                            stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
                          ),
                        ),
                      ),
                    ),
                    // Outer soft violet glow — an ellipse matching the
                    // portrait's own aspect ratio, nudged down toward the
                    // torso/laptop area of the artwork.
                    Align(
                      alignment: const Alignment(0, 0.15),
                      child: Transform.scale(
                        scale: _pulseAnimB.value,
                        child: Container(
                          width: w * 0.95,
                          height: h * 0.55,
                          decoration: BoxDecoration(
                            gradient: RadialGradient(
                              colors: [
                                AppColors.secondary.withOpacity(0.18),
                                AppColors.secondary.withOpacity(0.0),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Inner tighter, brighter cyan glow — sits lower still,
                    // roughly behind the laptop/screen area of the image.
                    Align(
                      alignment: const Alignment(0, 0.35),
                      child: Transform.scale(
                        scale: _pulseAnimA.value,
                        child: Container(
                          width: w * 0.6,
                          height: h * 0.3,
                          decoration: BoxDecoration(
                            gradient: RadialGradient(
                              colors: [
                                AppColors.primary.withOpacity(0.35),
                                AppColors.primary.withOpacity(0.0),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    // The character image itself — AnimatedSwitcher gives a
                    // smooth crossfade whenever imagePath changes (e.g.
                    // syncing with the currently typed role).
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 600),
                      switchInCurve: Curves.easeOut,
                      switchOutCurve: Curves.easeIn,
                      transitionBuilder: (child, animation) => FadeTransition(
                        opacity: animation,
                        child: ScaleTransition(
                          scale: Tween<double>(begin: 0.96, end: 1.0).animate(animation),
                          child: child,
                        ),
                      ),
                      child: Image.asset(
                        widget.imagePath,
                        key: ValueKey(widget.imagePath),
                        width: w,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
