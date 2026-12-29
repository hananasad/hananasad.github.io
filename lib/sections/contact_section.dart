import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../core/constants/app_links.dart';
import '../core/constants/portfolio_data.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/responsive.dart';
import '../core/utils/url_helpers.dart';
import '../widgets/hover_card.dart';
import '../widgets/section_header.dart';

/// Section 6: Contact Me with copyable email, location, social links, and
/// validated mailto contact form.
class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final name = _nameController.text.trim();
    final senderEmail = _emailController.text.trim();
    final subject = _subjectController.text.trim();
    final message = _messageController.text.trim();

    final body = 'Name: $name\nEmail: $senderEmail\n\n$message';

    await UrlHelpers.launchMailto(
      context,
      to: AppLinks.email,
      subject: subject,
      body: body,
    );

    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text(
            'Opened your email client with a pre-filled draft to ${AppLinks.email}.',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isMobile = Responsive.isMobile(context);

    final leftColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader(
          eyebrow: PortfolioData.contactEyebrow,
          title: PortfolioData.contactTitle,
          description: PortfolioData.contactDescription,
        ),
        const SizedBox(height: 28),
        HoverCard(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              _ContactIconBox(icon: Icons.mail_outline_rounded),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('EMAIL', style: AppTextStyles.eyebrow),
                    const SizedBox(height: 4),
                    SelectableText(
                      AppLinks.email,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: () => UrlHelpers.copyToClipboard(
                  context,
                  AppLinks.email,
                  feedbackMessage: 'Copied ${AppLinks.email} to clipboard.',
                ),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.accent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
                child: const Text('Copy'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        HoverCard(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              _ContactIconBox(icon: Icons.location_on_outlined),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('LOCATION', style: AppTextStyles.eyebrow),
                    const SizedBox(height: 4),
                    Text(
                      AppLinks.location,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _SocialLinkTile(
          icon: FontAwesomeIcons.linkedin,
          label: 'LinkedIn',
          url: AppLinks.linkedInUrl,
        ),
        const SizedBox(height: 10),
        _SocialLinkTile(
          icon: FontAwesomeIcons.github,
          label: 'GitHub',
          url: AppLinks.githubUrl,
        ),
      ],
    );

    final rightColumn = HoverCard(
      padding: EdgeInsets.all(isMobile ? 20 : 28),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (isMobile) ...[
              _LabeledField(
                label: 'Full Name',
                child: TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    hintText: 'Recruiter or hiring manager name',
                  ),
                  validator: _requiredValidator('Full Name'),
                ),
              ),
              const SizedBox(height: 16),
              _LabeledField(
                label: 'Email Address',
                child: TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    hintText: 'you@company.com',
                  ),
                  validator: _emailValidator,
                ),
              ),
            ] else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _LabeledField(
                      label: 'Full Name',
                      child: TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          hintText: 'Recruiter or hiring manager name',
                        ),
                        validator: _requiredValidator('Full Name'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _LabeledField(
                      label: 'Email Address',
                      child: TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          hintText: 'you@company.com',
                        ),
                        validator: _emailValidator,
                      ),
                    ),
                  ),
                ],
              ),
            const SizedBox(height: 18),
            _LabeledField(
              label: 'Subject',
              child: TextFormField(
                controller: _subjectController,
                decoration: const InputDecoration(
                  hintText:
                      'Internship opportunity, project inquiry, or collaboration',
                ),
                validator: _requiredValidator('Subject'),
              ),
            ),
            const SizedBox(height: 18),
            _LabeledField(
              label: 'Message',
              child: TextFormField(
                controller: _messageController,
                maxLines: 5,
                minLines: 4,
                decoration: const InputDecoration(
                  hintText: 'Write your message here...',
                ),
                validator: _requiredValidator('Message'),
              ),
            ),
            const SizedBox(height: 22),
            Wrap(
              spacing: 16,
              runSpacing: 12,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  'Direct replies sent from ${AppLinks.email}',
                  style: AppTextStyles.bodySmall.copyWith(
                    fontSize: 12.5,
                    color: AppColors.textMuted,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: _submitForm,
                  icon: const Icon(Icons.send_rounded, size: 17),
                  label: const Text('Send Message'),
                ),
              ],
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 380.ms);

    return SectionContainer(
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 5, child: leftColumn),
                const SizedBox(width: 48),
                Expanded(flex: 7, child: rightColumn),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                leftColumn,
                const SizedBox(height: 32),
                rightColumn,
              ],
            ),
    );
  }

  String? Function(String?) _requiredValidator(String fieldName) {
    return (value) {
      if (value == null || value.trim().isEmpty) {
        return '$fieldName is required.';
      }
      return null;
    };
  }

  String? _emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email Address is required.';
    }
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Enter a valid email address.';
    }
    return null;
  }
}

class _ContactIconBox extends StatelessWidget {
  const _ContactIconBox({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: AppColors.accentDark,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AppColors.accent.withValues(alpha: 0.22),
        ),
      ),
      child: Icon(icon, size: 18, color: AppColors.accent),
    );
  }
}

class _SocialLinkTile extends StatelessWidget {
  const _SocialLinkTile({
    required this.icon,
    required this.label,
    required this.url,
  });

  final FaIconData icon;
  final String label;
  final String? url;

  @override
  Widget build(BuildContext context) {
    final isConfigured = url != null && url!.trim().isNotEmpty;

    return HoverCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      onTap: () => UrlHelpers.launchExternalUrl(context, url, label: label),
      child: Row(
        children: [
          FaIcon(
            icon,
            size: 16,
            color: isConfigured ? AppColors.accent : AppColors.textMuted,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              isConfigured ? label : '$label (URL Pending)',
              style: AppTextStyles.bodySmall.copyWith(
                color: isConfigured
                    ? AppColors.textPrimary
                    : AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Icon(
            isConfigured ? Icons.open_in_new_rounded : Icons.info_outline_rounded,
            size: 15,
            color: AppColors.textMuted,
          ),
        ],
      ),
    );
  }
}

class _LabeledField extends StatelessWidget {
  const _LabeledField({
    required this.label,
    required this.child,
  });

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w500,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}
