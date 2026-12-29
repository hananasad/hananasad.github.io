import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../core/constants/app_links.dart';
import '../core/constants/portfolio_data.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/responsive.dart';
import '../core/utils/url_helpers.dart';

/// Section 1: Home / Hero matching Reference design.pdf.
class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onContactPressed,
  });

  final VoidCallback onContactPressed;

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isMobile = Responsive.isMobile(context);

    return SectionContainer(
      verticalPadding: isDesktop ? 76 : 44,
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 6,
                  child: _HeroContent(
                    isMobile: false,
                    onContactPressed: onContactPressed,
                  ),
                ),
                const SizedBox(width: 48),
                const Expanded(
                  flex: 5,
                  child: Center(
                    child: _BlendedProfilePortrait(maxSize: 400),
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: _BlendedProfilePortrait(
                    maxSize: isMobile ? 250 : 320,
                  ),
                ),
                const SizedBox(height: 32),
                _HeroContent(
                  isMobile: isMobile,
                  onContactPressed: onContactPressed,
                ),
              ],
            ),
    );
  }
}

class _HeroContent extends StatelessWidget {
  const _HeroContent({
    required this.isMobile,
    required this.onContactPressed,
  });

  final bool isMobile;
  final VoidCallback onContactPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Status pill + location tag
        Wrap(
          spacing: 12,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.accentDark,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: AppColors.accent.withValues(alpha: 0.25),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppColors.accent,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      PortfolioData.statusBadge,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.accent,
                        fontWeight: FontWeight.w600,
                        fontSize: isMobile ? 12 : 12.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Text(
              PortfolioData.locationTag,
              style: AppTextStyles.eyebrow.copyWith(letterSpacing: 1.5),
            ),
          ],
        ),
        const SizedBox(height: 22),

        // Name & role
        Text(
          PortfolioData.fullName,
          style: isMobile
              ? AppTextStyles.heroName.copyWith(fontSize: 34)
              : AppTextStyles.heroName,
        ),
        const SizedBox(height: 8),
        Text(
          PortfolioData.subtitle,
          style: isMobile
              ? AppTextStyles.heroSubtitle.copyWith(fontSize: 18)
              : AppTextStyles.heroSubtitle,
        ),
        const SizedBox(height: 18),

        // Bio
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            PortfolioData.heroBio,
            style: AppTextStyles.body.copyWith(
              fontSize: isMobile ? 14.5 : 15.5,
            ),
          ),
        ),
        const SizedBox(height: 28),

        // Action buttons
        Wrap(
          spacing: 14,
          runSpacing: 12,
          children: [
            ElevatedButton.icon(
              onPressed: () {
                final cvUrl = Uri.base.resolve(AppLinks.cvAssetPath).toString();
                UrlHelpers.launchExternalUrl(
                  context,
                  cvUrl,
                  label: 'CV',
                );
              },
              icon: const Icon(Icons.description_outlined, size: 18),
              label: const Text('View CV'),
            ),
            OutlinedButton.icon(
              onPressed: onContactPressed,
              icon: const Icon(Icons.arrow_downward_rounded, size: 18),
              label: const Text('Contact Me'),
            ),
          ],
        ),
        const SizedBox(height: 28),

        // Profiles row
        Wrap(
          spacing: 10,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              'PROFILES',
              style: AppTextStyles.eyebrow.copyWith(fontSize: 11),
            ),
            const SizedBox(width: 4),
            _ProfileLinkChip(
              icon: FontAwesomeIcons.linkedin,
              label: 'LinkedIn',
              url: AppLinks.linkedInUrl,
            ),
            _ProfileLinkChip(
              icon: FontAwesomeIcons.github,
              label: 'GitHub',
              url: AppLinks.githubUrl,
            ),
          ],
        ),
      ],
    ).animate().fadeIn(duration: 240.ms).slideY(
          begin: 0.03,
          end: 0,
          duration: 240.ms,
          curve: Curves.easeOut,
        );
  }
}

class _ProfileLinkChip extends StatefulWidget {
  const _ProfileLinkChip({
    required this.icon,
    required this.label,
    required this.url,
  });

  final FaIconData icon;
  final String label;
  final String? url;

  @override
  State<_ProfileLinkChip> createState() => _ProfileLinkChipState();
}

class _ProfileLinkChipState extends State<_ProfileLinkChip> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isConfigured = widget.url != null && widget.url!.trim().isNotEmpty;

    return Tooltip(
      message: isConfigured
          ? 'Open ${widget.label}'
          : '${widget.label} URL not configured yet',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: GestureDetector(
          onTap: () => UrlHelpers.launchExternalUrl(
            context,
            widget.url,
            label: widget.label,
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: _isHovered ? AppColors.borderHover : AppColors.border,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                FaIcon(
                  widget.icon,
                  size: 14,
                  color: _isHovered
                      ? AppColors.accent
                      : AppColors.textSecondary,
                ),
                const SizedBox(width: 8),
                Text(
                  widget.label,
                  style: AppTextStyles.chip.copyWith(
                    color: _isHovered
                        ? AppColors.textPrimary
                        : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Blends the original portrait photograph seamlessly into #0B0F17 with
/// soft radial and edge gradient fades—no rectangular card or visible border.
class _BlendedProfilePortrait extends StatelessWidget {
  const _BlendedProfilePortrait({required this.maxSize});

  final double maxSize;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: maxSize,
      height: maxSize * 1.06,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            AppLinks.profileImageAsset,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
            cacheWidth: 800,
            gaplessPlayback: true,
            filterQuality: FilterQuality.medium,
          ),
          // Radial + edge vignette fading seamlessly into #0B0F17
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0.0, -0.10),
                  radius: 0.72,
                  colors: [
                    Colors.transparent,
                    AppColors.background.withValues(alpha: 0.35),
                    AppColors.background,
                  ],
                  stops: const [0.48, 0.76, 1.0],
                ),
              ),
            ),
          ),
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.background.withValues(alpha: 0.25),
                    Colors.transparent,
                    Colors.transparent,
                    AppColors.background,
                  ],
                  stops: const [0.0, 0.14, 0.68, 1.0],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
