import 'package:flutter/material.dart';
import '../l10n/phoenix_strings.dart';
import '../theme/phoenix_theme.dart';
import '../widgets/phoenix_glass_card.dart';
import '../widgets/phoenix_power_button.dart';

/// Main Phoenix VPN desktop screen (NO manual Add Account tab!).
/// Wire the callbacks directly to the existing arman-vpn-core controller.
class PhoenixHomeScreen extends StatelessWidget {
  final PhoenixStrings strings;
  final PhoenixConnectionState connectionState;
  final String selectedServerName;
  final String downloadSpeed;
  final String uploadSpeed;
  final int pingMs;
  final String sessionDuration;
  final int activePoolNodes;
  final VoidCallback onToggleConnect;
  final VoidCallback onOpenServers;
  final VoidCallback onRotateNode;
  final VoidCallback onToggleLanguage;
  final VoidCallback onOpenSettings;

  const PhoenixHomeScreen({
    super.key,
    required this.strings,
    required this.connectionState,
    required this.selectedServerName,
    required this.downloadSpeed,
    required this.uploadSpeed,
    required this.pingMs,
    required this.sessionDuration,
    required this.activePoolNodes,
    required this.onToggleConnect,
    required this.onOpenServers,
    required this.onRotateNode,
    required this.onToggleLanguage,
    required this.onOpenSettings,
  });

  String get _statusText {
    switch (connectionState) {
      case PhoenixConnectionState.connected:
        return strings.statusConnected;
      case PhoenixConnectionState.connecting:
        return strings.statusConnecting;
      case PhoenixConnectionState.disconnected:
        return strings.statusDisconnected;
    }
  }

  String get _buttonLabel {
    switch (connectionState) {
      case PhoenixConnectionState.connected:
        return strings.tapToDisconnect;
      case PhoenixConnectionState.connecting:
        return '...';
      case PhoenixConnectionState.disconnected:
        return strings.tapToConnect;
    }
  }

  Color get _statusColor {
    switch (connectionState) {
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
    final isConnected = connectionState == PhoenixConnectionState.connected;

    return Directionality(
      textDirection:
          strings.isPersian ? TextDirection.rtl : TextDirection.ltr,
      child: Container(
        decoration: const BoxDecoration(gradient: PhoenixColors.backgroundGradient),
        child: Stack(
          children: [
            // Ambient fiery background orbs
            Positioned(
              top: -120,
              left: -80,
              child: _AmbientGlowOrb(
                size: 340,
                color: PhoenixColors.fireOrange.withValues(alpha: 0.16),
              ),
            ),
            Positioned(
              bottom: -140,
              right: -60,
              child: _AmbientGlowOrb(
                size: 360,
                color: PhoenixColors.crimson.withValues(alpha: 0.14),
              ),
            ),

            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                child: Column(
                  children: [
                    // Top header bar
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: PhoenixColors.phoenixGradient,
                            boxShadow: [
                              BoxShadow(
                                color: PhoenixColors.fireOrange
                                    .withValues(alpha: 0.4),
                                blurRadius: 16,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.local_fire_department_rounded,
                            color: Color(0xFF120806),
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              strings.appName,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: PhoenixColors.textPrimary,
                              ),
                            ),
                            Text(
                              strings.subtitle,
                              style: const TextStyle(
                                fontSize: 11,
                                color: PhoenixColors.gold,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        _GlassIconChip(
                          icon: Icons.translate_rounded,
                          label: strings.isPersian ? 'EN' : 'FA',
                          onTap: onToggleLanguage,
                        ),
                        const SizedBox(width: 10),
                        _GlassIconChip(
                          icon: Icons.tune_rounded,
                          onTap: onOpenSettings,
                        ),
                      ],
                    ),

                    const Spacer(),

                    // Status pill
                    PhoenixGlassCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 8,
                      ),
                      borderRadius: 999,
                      glowing: isConnected,
                      glowColor: _statusColor,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 9,
                            height: 9,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _statusColor,
                              boxShadow: [
                                BoxShadow(
                                  color: _statusColor.withValues(alpha: 0.8),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            _statusText,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Central glowing Phoenix power button
                    PhoenixPowerButton(
                      state: connectionState,
                      label: _buttonLabel,
                      onPressed: onToggleConnect,
                    ),

                    const SizedBox(height: 14),

                    // Anonymized hidden random-pool indicator (NO credentials shown)
                    Text(
                      '${strings.smartNodePool} • $activePoolNodes',
                      style: const TextStyle(
                        fontSize: 12,
                        color: PhoenixColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextButton.icon(
                      onPressed: onRotateNode,
                      icon: const Icon(Icons.shuffle_rounded, size: 16),
                      label: Text(strings.switchNode),
                      style: TextButton.styleFrom(
                        foregroundColor: PhoenixColors.gold,
                      ),
                    ),

                    const Spacer(),

                    // Server selector glass card
                    PhoenixGlassCard(
                      onTap: onOpenServers,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.public_rounded,
                            color: PhoenixColors.fireOrange,
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  selectedServerName,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  strings.poolRandomHint,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: PhoenixColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            strings.changeServer,
                            style: const TextStyle(
                              color: PhoenixColors.gold,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.chevron_right_rounded,
                            color: PhoenixColors.gold,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Live telemetry row
                    Row(
                      children: [
                        Expanded(
                          child: _MetricCard(
                            icon: Icons.south_rounded,
                            label: strings.download,
                            value: downloadSpeed,
                            color: PhoenixColors.connected,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _MetricCard(
                            icon: Icons.north_rounded,
                            label: strings.upload,
                            value: uploadSpeed,
                            color: PhoenixColors.fireOrange,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _MetricCard(
                            icon: Icons.speed_rounded,
                            label: strings.ping,
                            value: '$pingMs ms',
                            color: PhoenixColors.gold,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _MetricCard(
                            icon: Icons.timer_outlined,
                            label: strings.duration,
                            value: sessionDuration,
                            color: PhoenixColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return PhoenixGlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      borderRadius: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: color),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: PhoenixColors.textMuted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: PhoenixColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _GlassIconChip extends StatelessWidget {
  final IconData icon;
  final String? label;
  final VoidCallback onTap;

  const _GlassIconChip({
    required this.icon,
    this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return PhoenixGlassCard(
      onTap: onTap,
      padding: EdgeInsets.symmetric(
        horizontal: label != null ? 12 : 10,
        vertical: 9,
      ),
      borderRadius: 12,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: PhoenixColors.textPrimary),
          if (label != null) ...[
            const SizedBox(width: 6),
            Text(
              label!,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: PhoenixColors.gold,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _AmbientGlowOrb extends StatelessWidget {
  final double size;
  final Color color;

  const _AmbientGlowOrb({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, color.withValues(alpha: 0)],
          ),
        ),
      ),
    );
  }
}
