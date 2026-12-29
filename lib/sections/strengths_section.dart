import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants/portfolio_data.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/responsive.dart';
import '../widgets/hover_card.dart';
import '../widgets/section_header.dart';

/// Section 5: Strengths displaying all 8 approved attributes in a responsive grid.
class StrengthsSection extends StatelessWidget {
  const StrengthsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isTablet = Responsive.isTablet(context);
    final cols = isDesktop ? 4 : (isTablet ? 2 : 1);
    final items = PortfolioData.strengthItems;

    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            eyebrow: PortfolioData.strengthsEyebrow,
            title: PortfolioData.strengthsTitle,
          ),
          const SizedBox(height: 36),
          if (cols == 1)
            Column(
              children: List.generate(items.length, (index) {
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: index < items.length - 1 ? 16 : 0,
                  ),
                  child: _StrengthCard(item: items[index]),
                );
              }),
            )
          else
            Column(
              children: [
                for (var i = 0; i < items.length; i += cols)
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: i + cols < items.length ? 20 : 0,
                    ),
                    child: IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (var j = 0; j < cols; j++) ...[
                            if (j > 0) const SizedBox(width: 20),
                            Expanded(
                              child: i + j < items.length
                                  ? _StrengthCard(item: items[i + j])
                                  : const SizedBox.shrink(),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _StrengthCard extends StatelessWidget {
  const _StrengthCard({required this.item});

  final StrengthItem item;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.accentDark,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.accent.withValues(alpha: 0.22),
              ),
            ),
            child: Icon(item.icon, size: 19, color: AppColors.accent),
          ),
          const SizedBox(height: 16),
          Text(
            item.title,
            style: AppTextStyles.cardTitle.copyWith(fontSize: 16.5),
          ),
          const SizedBox(height: 8),
          Text(item.description, style: AppTextStyles.bodySmall),
        ],
      ),
    ).animate().fadeIn(duration: 360.ms).slideY(
          begin: 0.04,
          end: 0,
          duration: 360.ms,
          curve: Curves.easeOut,
        );
  }
}
