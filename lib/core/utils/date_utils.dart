import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

enum SeverityType {
  low,
  medium,
  high,
  critical,
}

class SeverityBadge extends StatefulWidget {
  final SeverityType severity;
  final bool animated;
  final bool compact;

  const SeverityBadge({
    super.key,
    required this.severity,
    this.animated = true,
    this.compact = false,
  });

  @override
  State<SeverityBadge> createState() => _SeverityBadgeState();
}

class _SeverityBadgeState extends State<SeverityBadge>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _pulseAnimation = Tween<double>(begin: 0.85, end: 1.05)
        .animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeInOut,
      ),
    );

    if (widget.animated &&
        widget.severity == SeverityType.critical) {
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  Color _getColor() {
    switch (widget.severity) {
      case SeverityType.low:
        return AppColors.severityLow;
      case SeverityType.medium:
        return AppColors.severityMedium;
      case SeverityType.high:
        return AppColors.severityHigh;
      case SeverityType.critical:
        return AppColors.severityCritical;
    }
  }

  IconData _getIcon() {
    switch (widget.severity) {
      case SeverityType.low:
        return Icons.shield_outlined;
      case SeverityType.medium:
        return Icons.warning_amber_rounded;
      case SeverityType.high:
        return Icons.priority_high_rounded;
      case SeverityType.critical:
        return Icons.report_gmailerrorred_rounded;
    }
  }

  String _getLabel() {
    return widget.severity.name.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final color = _getColor();
    final height = widget.compact ? 28.0 : 34.0;

    Widget badge = Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            color.withOpacity(0.15),
            color.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: color.withOpacity(0.6),
          width: 1.2,
        ),
        boxShadow: widget.severity == SeverityType.critical
            ? [
                BoxShadow(
                  color: color.withOpacity(0.5),
                  blurRadius: 16,
                  spreadRadius: 2,
                )
              ]
            : [],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _getIcon(),
            size: widget.compact ? 16 : 18,
            color: color,
          ),
          const SizedBox(width: 6),
          Text(
            _getLabel(),
            style: TextStyle(
              fontSize: widget.compact ? 11 : 13,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
              color: color,
            ),
          ),
        ],
      ),
    );

    if (widget.animated &&
        widget.severity == SeverityType.critical) {
      return AnimatedBuilder(
        animation: _pulseAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _pulseAnimation.value,
            child: badge,
          );
        },
      );
    }

    return badge;
  }
}