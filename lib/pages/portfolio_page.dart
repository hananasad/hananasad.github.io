import 'package:flutter/material.dart';
import '../core/constants/portfolio_data.dart';
import '../core/theme/app_colors.dart';
import '../sections/contact_section.dart';
import '../sections/education_section.dart';
import '../sections/experience_section.dart';
import '../sections/hero_section.dart';
import '../sections/skills_section.dart';
import '../sections/strengths_section.dart';
import '../widgets/footer.dart';
import '../widgets/navbar.dart';

/// Main scrollable portfolio page coordinating sticky navigation, section
/// GlobalKeys, smooth scrolling, and all 6 portfolio sections.
class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();

  final Map<PortfolioSection, GlobalKey> _sectionKeys = {
    for (final section in PortfolioSection.values) section: GlobalKey(),
  };

  PortfolioSection _activeSection = PortfolioSection.home;
  bool _isProgrammaticScroll = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isProgrammaticScroll) return;

    const triggerOffset = 140.0;
    PortfolioSection current = PortfolioSection.home;

    for (final section in PortfolioSection.values) {
      final ctx = _sectionKeys[section]?.currentContext;
      if (ctx == null) continue;
      final renderObj = ctx.findRenderObject();
      if (renderObj is! RenderBox || !renderObj.hasSize) continue;

      final dy = renderObj.localToGlobal(Offset.zero).dy;
      if (dy <= triggerOffset) {
        current = section;
      }
    }

    if (current != _activeSection) {
      setState(() => _activeSection = current);
    }
  }

  Future<void> _scrollToSection(PortfolioSection section) async {
    final targetContext = _sectionKeys[section]?.currentContext;
    if (targetContext == null) return;

    setState(() {
      _activeSection = section;
      _isProgrammaticScroll = true;
    });

    await Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 550),
      curve: Curves.easeInOutCubic,
      alignment: 0.0,
    );

    if (mounted) {
      _isProgrammaticScroll = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      endDrawer: PortfolioMobileDrawer(
        activeSection: _activeSection,
        onSelectSection: _scrollToSection,
      ),
      body: Column(
        children: [
          PortfolioNavbar(
            activeSection: _activeSection,
            onSelectSection: _scrollToSection,
            onOpenMobileMenu: () => _scaffoldKey.currentState?.openEndDrawer(),
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _SectionDivider(
                    key: _sectionKeys[PortfolioSection.home],
                    child: HeroSection(
                      onContactPressed: () =>
                          _scrollToSection(PortfolioSection.contact),
                    ),
                  ),
                  _SectionDivider(
                    key: _sectionKeys[PortfolioSection.education],
                    child: const EducationSection(),
                  ),
                  _SectionDivider(
                    key: _sectionKeys[PortfolioSection.experience],
                    child: const ExperienceSection(),
                  ),
                  _SectionDivider(
                    key: _sectionKeys[PortfolioSection.skills],
                    child: const SkillsSection(),
                  ),
                  _SectionDivider(
                    key: _sectionKeys[PortfolioSection.strengths],
                    child: const StrengthsSection(),
                  ),
                  SizedBox(
                    key: _sectionKeys[PortfolioSection.contact],
                    child: const ContactSection(),
                  ),
                  PortfolioFooter(
                    onBackToTop: () => _scrollToSection(PortfolioSection.home),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionDivider extends StatelessWidget {
  const _SectionDivider({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Container(
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: AppColors.border, width: 0.6),
          ),
        ),
        child: child,
      ),
    );
  }
}
