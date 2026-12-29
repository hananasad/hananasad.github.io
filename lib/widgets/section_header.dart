import 'package:flutter/material.dart';
import '../core/theme/app_text_styles.dart';

/// Reusable section header with uppercase eyebrow, title, and optional description.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.description,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });

  final String eyebrow;
  final String title;
  final String? description;
  final CrossAxisAlignment crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    final textAlign = crossAxisAlignment == CrossAxisAlignment.center
        ? TextAlign.center
        : TextAlign.start;

    return Column(
      crossAxisAlignment: crossAxisAlignment,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          eyebrow.toUpperCase(),
          style: AppTextStyles.eyebrow,
          textAlign: textAlign,
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: AppTextStyles.sectionTitle,
          textAlign: textAlign,
        ),
        if (description != null && description!.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(
            description!,
            style: AppTextStyles.body,
            textAlign: textAlign,
          ),
        ],
      ],
    );
  }
}
