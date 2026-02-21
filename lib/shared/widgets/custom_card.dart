import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

enum CardAccentType {
  none,
  primary,
  success,
  warning,
  error,
  severityLow,
  severityMedium,
  severityHigh,
  severityCritical,
}

class CustomCard extends StatefulWidget {
  final Widget child;
  final String? title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final CardAccentType accentType;
  final bool glassEffect;
  final EdgeInsetsGeometry padding;

  const CustomCard({
    super.key,
    required this.child,
    this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.accentType = CardAccentType.none,
    this.glassEffect = false,
    this.padding = const EdgeInsets.all(20),
  });

  @override
  State<CustomCard> createState() => _CustomCardState();
}

class _CustomCardState extends State<CustomCard> {
  bool _isHovered = false;

  Color _resolveAccentColor() {
    switch (widget.accentType) {
      case CardAccentType.primary:
        return AppColors.primary;
      case CardAccentType.success:
        return AppColors.success;
      case CardAccentType.warning:
        return AppColors.warning;
      case CardAccentType.error:
        return AppColors.error;
      case CardAccentType.severityLow:
        return AppColors.severityLow;
      case CardAccentType.severityMedium:
        return AppColors.severityMedium;
      case CardAccentType.severityHigh:
        return AppColors.severityHigh;
      case CardAccentType.severityCritical:
        return AppColors.severityCritical;
      case CardAccentType.none:
      default:
        return Colors.transparent;
    }
  }

  @override
  Widget build(BuildContext context) {
    final accentColor = _resolveAccentColor();

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(
                _isHovered ? 0.12 : 0.06,
              ),
              blurRadius: _isHovered ? 16 : 8,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Material(
          color: widget.glassEffect
              ? Colors.white.withOpacity(0.75)
              : Colors.white,
          borderRadius: BorderRadius.circular(18),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: widget.onTap,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: widget.glassEffect
                    ? LinearGradient(
                        colors: [
                          Colors.white.withOpacity(0.85),
                          Colors.white.withOpacity(0.65),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : null,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (widget.accentType != CardAccentType.none)
                    Container(
                      width: 6,
                      decoration: BoxDecoration(
                        color: accentColor,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(18),
                          bottomLeft: Radius.circular(18),
                        ),
                      ),
                    ),
                  Expanded(
                    child: Padding(
                      padding: widget.padding,
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (widget.title != null)
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    widget.title!,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                if (widget.trailing != null)
                                  widget.trailing!,
                              ],
                            ),
                          if (widget.subtitle != null) ...[
                            const SizedBox(height: 6),
                            Text(
                              widget.subtitle!,
                              style: const TextStyle(
                                color:
                                    AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                          ],
                          if (widget.title != null ||
                              widget.subtitle != null)
                            const SizedBox(height: 14),
                          widget.child,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}