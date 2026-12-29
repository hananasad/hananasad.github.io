import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

/// Reusable skill/technology chip matching the Stitch reference design.
class SkillChip extends StatefulWidget {
  const SkillChip({
    super.key,
    required this.label,
    this.isHighlighted = false,
  });

  final String label;
  final bool isHighlighted;

  @override
  State<SkillChip> createState() => _SkillChipState();
}

class _SkillChipState extends State<SkillChip> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final activeBorder = widget.isHighlighted || _isHovered;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: widget.isHighlighted
              ? AppColors.accentDark
              : AppColors.surfaceElevated,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: activeBorder ? AppColors.borderHover : AppColors.border,
          ),
        ),
        child: Text(
          widget.label,
          style: AppTextStyles.chip.copyWith(
            color: widget.isHighlighted
                ? AppColors.accent
                : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
