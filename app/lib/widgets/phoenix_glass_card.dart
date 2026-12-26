import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/phoenix_theme.dart';

/// Frosted glassmorphic card with optional fiery ambient glow border.
class PhoenixGlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final double blurSigma;
  final bool glowing;
  final Color glowColor;
  final VoidCallback? onTap;

  const PhoenixGlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = 20,
    this.blurSigma = 18,
    this.glowing = false,
    this.glowColor = PhoenixColors.fireOrange,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor =
        glowing ? glowColor.withValues(alpha: 0.55) : PhoenixColors.borderSubtle;

    final card = ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutCubic,
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0x99191114),
                glowing
                    ? glowColor.withValues(alpha: 0.14)
                    : const Color(0x66120D10),
              ],
            ),
            border: Border.all(color: borderColor, width: glowing ? 1.3 : 1),
            boxShadow: glowing
                ? [
                    BoxShadow(
                      color: glowColor.withValues(alpha: 0.25),
                      blurRadius: 28,
                      spreadRadius: 1,
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.35),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
          ),
          child: child,
        ),
      ),
    );

    if (onTap == null) return card;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(borderRadius),
        onTap: onTap,
        child: card,
      ),
    );
  }
}
