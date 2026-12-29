import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants/portfolio_data.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/responsive.dart';
import '../widgets/hover_card.dart';
import '../widgets/section_header.dart';

/// Section 2: Education with asymmetric 2-column layout and vertical timeline.
class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    const header = SectionHeader(
      eyebrow: PortfolioData.educationEyebrow,
      title: PortfolioData.educationTitle,
      description: PortfolioData.educationDescription,
    );

    final timeline = Column(
      children: List.generate(PortfolioData.educationItems.length, (index) {
        final item = PortfolioData.educationItems[index];
        final isLast = index == PortfolioData.educationItems.length - 1;
        return _EducationTimelineItem(item: item, isLast: isLast);
      }),
    );

    return SectionContainer(
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(flex: 4, child: header),
                const SizedBox(width: 48),
                Expanded(flex: 7, child: timeline),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                header,
                const SizedBox(height: 32),
                timeline,
              ],
            ),
    );
  }
}

class _EducationTimelineItem extends StatelessWidget {
  const _EducationTimelineItem({
    required this.item,
    required this.isLast,
  });

  final EducationItem item;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Timeline track + node
          SizedBox(
            width: 24,
            child: Column(
              children: [
                const SizedBox(height: 28),
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: item.isCurrent
                        ? AppColors.accent
                        : AppColors.textMuted,
                    shape: BoxShape.circle,
                    boxShadow: item.isCurrent
                        ? [
                            BoxShadow(
                              color: AppColors.accent.withValues(alpha: 0.55),
                              blurRadius: 8,
                            ),
                          ]
                        : null,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1.5,
                      color: AppColors.border,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 20),
              child: HoverCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: item.isCurrent
                                ? AppColors.accentDark
                                : AppColors.surfaceElevated,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: item.isCurrent
                                  ? AppColors.accent.withValues(alpha: 0.25)
                                  : AppColors.border,
                            ),
                          ),
                          child: Text(
                            item.period,
                            style: AppTextStyles.bodySmall.copyWith(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: item.isCurrent
                                  ? AppColors.accent
                                  : AppColors.textSecondary,
                            ),
                          ),
                        ),
                        Text(
                          item.levelLabel,
                          style: AppTextStyles.eyebrow.copyWith(
                            fontSize: 10.5,
                            letterSpacing: 1.4,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(item.degree, style: AppTextStyles.cardTitle),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          item.isCurrent
                              ? Icons.school_outlined
                              : Icons.account_balance_outlined,
                          size: 16,
                          color: AppColors.textMuted,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            item.institution,
                            style: AppTextStyles.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 380.ms).slideY(
                    begin: 0.04,
                    end: 0,
                    duration: 380.ms,
                    curve: Curves.easeOut,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
