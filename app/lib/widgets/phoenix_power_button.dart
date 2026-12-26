import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/phoenix_theme.dart';

enum PhoenixConnectionState { disconnected, connecting, connected }

/// Central animated neon power button with pulsing fiery aura rings.
class PhoenixPowerButton extends StatefulWidget {
  final PhoenixConnectionState state;
  final VoidCallback onPressed;
  final String label;

  const PhoenixPowerButton({
    super.key,
    required this.state,
    required this.onPressed,
    required this.label,
  });

  @override
  State<PhoenixPowerButton> createState() => _PhoenixPowerButtonState();
}

class _PhoenixPowerButtonState extends State<PhoenixPowerButton>
    with TickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final AnimationController _spinController;
  bool _hovered = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);

    _spinController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _spinController.dispose();
    super.dispose();
  }

  Color get _accent {
    switch (widget.state) {
      case PhoenixConnectionState.connected:
        return PhoenixColors.connected;
      case PhoenixConnectionState.connecting:
        return PhoenixColors.connecting;
      case PhoenixConnectionState.disconnected:
        return PhoenixColors.fireOrange;
    }
  }

  @override
  Widget build(BuildContext context) {
    final accent = _accent;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedBuilder(
          animation: Listenable.merge([_pulseController, _spinController]),
          builder: (context, _) {
            final pulse = _pulseController.value;
            final spin = _spinController.value * 2 * math.pi;

            return SizedBox(
              width: 240,
              height: 240,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Outer ambient glow
                  Container(
                    width: 196 + pulse * 36,
                    height: 196 + pulse * 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          accent.withValues(alpha: 0.24 + pulse * 0.14),
                          accent.withValues(alpha: 0.0),
                        ],
                      ),
                    ),
                  ),
                  // Rotating energy arc while connecting or connected
                  if (widget.state != PhoenixConnectionState.disconnected)
                    Transform.rotate(
                      angle: spin,
                      child: CustomPaint(
                        size: const Size(204, 204),
                        painter: _EnergyArcPainter(color: accent),
                      ),
                    ),
                  // Main glassmorphic orb button
                  AnimatedScale(
                    duration: const Duration(milliseconds: 220),
                    scale: _hovered ? 1.05 : 1.0,
                    child: Container(
                      width: 164,
                      height: 164,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            const Color(0xFF1F1415),
                            const Color(0xFF0E090B),
                          ],
                        ),
                        border: Border.all(
                          color: accent.withValues(alpha: _hovered ? 0.95 : 0.65),
                          width: 2.2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: accent.withValues(alpha: 0.35 + pulse * 0.2),
                            blurRadius: _hovered ? 42 : 30,
                            spreadRadius: 2,
                          ),
                          BoxShadow(
                            color: PhoenixColors.crimson.withValues(alpha: 0.20),
                            blurRadius: 54,
                            spreadRadius: -4,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            widget.state == PhoenixConnectionState.connected
                                ? Icons.shield_rounded
                                : Icons.local_fire_department_rounded,
                            size: 56,
                            color: accent,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            widget.label,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: PhoenixColors.textPrimary,
                              letterSpacing: 0.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _EnergyArcPainter extends CustomPainter {
  final Color color;
  _EnergyArcPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(4, 4, size.width - 8, size.height - 8);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        colors: [
          color.withValues(alpha: 0.0),
          color.withValues(alpha: 0.9),
          PhoenixColors.gold.withValues(alpha: 0.95),
          color.withValues(alpha: 0.0),
        ],
        stops: const [0.0, 0.35, 0.55, 1.0],
      ).createShader(rect);

    canvas.drawArc(rect, 0, math.pi * 1.45, false, paint);
  }

  @override
  bool shouldRepaint(covariant _EnergyArcPainter oldDelegate) =>
      oldDelegate.color != color;
}
