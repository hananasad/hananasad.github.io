import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants/portfolio_data.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/responsive.dart';
import '../widgets/hover_card.dart';
import '../widgets/section_header.dart';
import '../widgets/skill_chip.dart';

/// Section 4: Technical Skills with interactive category filtering.
class SkillsSection extends StatefulWidget {
  const SkillsSection({super.key});

  @override
  State<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends State<SkillsSection> {
  String _selectedFilter = 'All';

  List<SkillCategory> get _filteredCategories {
    if (_selectedFilter == 'All') {
      return PortfolioData.skillCategories;
    }
    return PortfolioData.skillCategories
        .where((c) => c.filterKey == _selectedFilter)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isTablet = Responsive.isTablet(context);
    final categories = _filteredCategories;

    final filterBar = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: PortfolioData.skillFilters.map((filter) {
        final isSelected = filter == _selectedFilter;
        return _FilterPill(
          label: filter,
          isSelected: isSelected,
          onTap: () => setState(() => _selectedFilter = filter),
        );
      }).toList(),
    );

    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isDesktop)
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SectionHeader(
                  eyebrow: PortfolioData.skillsEyebrow,
                  title: PortfolioData.skillsTitle,
                ),
                const SizedBox(width: 24),
                Flexible(child: filterBar),
              ],
            )
          else ...[
            const SectionHeader(
              eyebrow: PortfolioData.skillsEyebrow,
              title: PortfolioData.skillsTitle,
            ),
            const SizedBox(height: 20),
            filterBar,
          ],
          const SizedBox(height: 36),
          _buildGrid(
            categories: categories,
            isDesktop: isDesktop,
            isTablet: isTablet,
          ),
        ],
      ),
    );
  }

  Widget _buildGrid({
    required List<SkillCategory> categories,
    required bool isDesktop,
    required bool isTablet,
  }) {
    if (isDesktop && _selectedFilter == 'All' && categories.length == 5) {
      // Exact 3-top + 2-bottom layout from Reference design.pdf
      return Column(
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _SkillCategoryCard(category: categories[0])),
                const SizedBox(width: 20),
                Expanded(child: _SkillCategoryCard(category: categories[1])),
                const SizedBox(width: 20),
                Expanded(child: _SkillCategoryCard(category: categories[2])),
              ],
            ),
          ),
          const SizedBox(height: 20),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _SkillCategoryCard(category: categories[3])),
                const SizedBox(width: 20),
                Expanded(child: _SkillCategoryCard(category: categories[4])),
              ],
            ),
          ),
        ],
      );
    }

    if (isDesktop || isTablet) {
      final cols = isDesktop ? 3 : 2;
      final rows = <Widget>[];
      for (var i = 0; i < categories.length; i += cols) {
        final slice = categories.skip(i).take(cols).toList();
        rows.add(
          Padding(
            padding: EdgeInsets.only(bottom: i + cols < categories.length ? 20 : 0),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var j = 0; j < cols; j++) ...[
                    if (j > 0) const SizedBox(width: 20),
                    Expanded(
                      child: j < slice.length
                          ? _SkillCategoryCard(category: slice[j])
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      }
      return Column(children: rows);
    }

    // Mobile single column
    return Column(
      children: List.generate(categories.length, (index) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: index < categories.length - 1 ? 16 : 0,
          ),
          child: _SkillCategoryCard(category: categories[index]),
        );
      }),
    );
  }
}

class _FilterPill extends StatefulWidget {
  const _FilterPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_FilterPill> createState() => _FilterPillState();
}

class _FilterPillState extends State<_FilterPill> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? AppColors.accent
                : AppColors.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: widget.isSelected
                  ? AppColors.accent
                  : _isHovered
                      ? AppColors.borderHover
                      : AppColors.border,
            ),
          ),
          child: Text(
            widget.label,
            style: AppTextStyles.bodySmall.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: widget.isSelected
                  ? AppColors.accentTextOnButton
                  : _isHovered
                      ? AppColors.textPrimary
                      : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _SkillCategoryCard extends StatelessWidget {
  const _SkillCategoryCard({required this.category});

  final SkillCategory category;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(category.title, style: AppTextStyles.cardTitle),
              ),
              Icon(category.icon, size: 20, color: AppColors.accent),
            ],
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: category.skills
                .map((skill) => SkillChip(label: skill))
                .toList(),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 320.ms).slideY(
          begin: 0.03,
          end: 0,
          duration: 320.ms,
          curve: Curves.easeOut,
        );
  }
}
