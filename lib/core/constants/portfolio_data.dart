import 'package:flutter/material.dart';

/// Enumeration of top-level navigation sections in exact reference order.
enum PortfolioSection {
  home('Home'),
  education('Education'),
  experience('Experience'),
  skills('Skills'),
  strengths('Strengths'),
  contact('Contact');

  const PortfolioSection(this.label);
  final String label;
}

class EducationItem {
  const EducationItem({
    required this.degree,
    required this.institution,
    required this.period,
    required this.levelLabel,
    this.isCurrent = false,
  });

  final String degree;
  final String institution;
  final String period;
  final String levelLabel;
  final bool isCurrent;
}

class ExperienceItem {
  const ExperienceItem({
    required this.role,
    required this.company,
    required this.period,
    required this.highlights,
    this.isCurrent = false,
  });

  final String role;
  final String company;
  final String period;
  final List<String> highlights;
  final bool isCurrent;
}

class SkillCategory {
  const SkillCategory({
    required this.filterKey,
    required this.title,
    required this.icon,
    required this.skills,
  });

  final String filterKey;
  final String title;
  final IconData icon;
  final List<String> skills;
}

class StrengthItem {
  const StrengthItem({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;
}

/// Centralized, strictly verified portfolio content matching Reference design.pdf.
abstract final class PortfolioData {
  // Brand & Hero
  static const String brandName = 'Hanan Asad';
  static const String fullName = 'Muhammad Hanan Asad';
  static const String subtitle = 'Computer Science Student';
  static const String statusBadge = 'UET Taxila • Class of 2027';
  static const String locationTag = 'RAWALPINDI, PAKISTAN';
  static const String heroBio =
      'Computer Science student at UET Taxila with practical experience in Flutter '
      'development, Linux, Docker, and cloud deployment. Also gained industry exposure '
      'to SAP ERP at FFC. Passionate about software development, DevOps, and '
      'exploring emerging technologies.';

  // Education
  static const String educationEyebrow = 'ACADEMIC BACKGROUND';
  static const String educationTitle = 'Education';
  static const String educationDescription =
      'Formal academic foundation in computer science, engineering principles, '
      'and analytical problem-solving.';

  static const List<EducationItem> educationItems = [
    EducationItem(
      degree: 'BS Computer Science',
      institution: 'University of Engineering and Technology (UET), Taxila',
      period: '2023 – 2027',
      levelLabel: 'UNDERGRADUATE DEGREE',
      isCurrent: true,
    ),
    EducationItem(
      degree: 'Intermediate – Pre-Engineering',
      institution: 'Emalah Foundation School & College',
      period: '2021 – 2023',
      levelLabel: 'HIGHER SECONDARY',
      isCurrent: false,
    ),
  ];

  // Experience (verified user corrections)
  static const String experienceEyebrow = 'INDUSTRY & CLIENT WORK';
  static const String experienceTitle = 'Experience';
  static const String experienceDescription =
      'Practical exposure to enterprise SAP ERP operations and client-facing '
      'technical support.';

  static const List<ExperienceItem> experienceItems = [
    ExperienceItem(
      role: 'SAP Intern',
      company: 'Fauji Fertilizer Company (FFC)',
      period: 'JULY 2026 – AUGUST 2026',
      highlights: [
        'Exposure to SAP MM (Materials Management) and SAP SD (Sales & Distribution).',
        'Hands-on practice of the end-to-end Order-to-Cash (O2C) process in SAP S/4HANA IDES.',
      ],
    ),
    ExperienceItem(
      role: 'Freelance Customer Experience Support',
      company: 'Self-Employed',
      period: '2026 – PRESENT',
      isCurrent: true,
      highlights: [
        'Shopify order management, customer inquiries, song edits, refunds, and cancellations.',
        'Daily customer support operations using Gorgias, CommsLayer, and Shopify.',
      ],
    ),
  ];

  // Technical Skills
  static const String skillsEyebrow = 'CAPABILITIES & STACK';
  static const String skillsTitle = 'Technical Skills';

  static const List<String> skillFilters = [
    'All',
    'Programming',
    'Development',
    'DevOps & Cloud',
    'Enterprise',
    'AI-Assisted',
  ];

  static const List<SkillCategory> skillCategories = [
    SkillCategory(
      filterKey: 'Programming',
      title: 'Programming',
      icon: Icons.code_rounded,
      skills: ['C/C++', 'Python', 'Dart'],
    ),
    SkillCategory(
      filterKey: 'Development',
      title: 'Development',
      icon: Icons.developer_mode_rounded,
      skills: ['Flutter', 'Git', 'GitHub'],
    ),
    SkillCategory(
      filterKey: 'DevOps & Cloud',
      title: 'DevOps & Cloud',
      icon: Icons.cloud_outlined,
      skills: ['Linux', 'Docker', 'Docker Compose', 'AWS EC2'],
    ),
    SkillCategory(
      filterKey: 'Enterprise',
      title: 'Enterprise Tools',
      icon: Icons.business_center_outlined,
      skills: ['SAP ERP (MM & SD)', 'Shopify'],
    ),
    SkillCategory(
      filterKey: 'AI-Assisted',
      title: 'AI-Assisted Development',
      icon: Icons.auto_awesome_outlined,
      skills: ['Google Antigravity'],
    ),
  ];

  // Strengths
  static const String strengthsEyebrow = 'CORE ATTRIBUTES';
  static const String strengthsTitle = 'Strengths';

  static const List<StrengthItem> strengthItems = [
    StrengthItem(
      title: 'Problem-Solving',
      description: 'Breaking complex technical issues into clear, verifiable steps.',
      icon: Icons.lightbulb_outline_rounded,
    ),
    StrengthItem(
      title: 'Quick Learning',
      description: 'Ramping up rapidly on new frameworks, enterprise modules, and tooling.',
      icon: Icons.bolt_rounded,
    ),
    StrengthItem(
      title: 'Adaptability',
      description: 'Adjusting smoothly across academic, corporate SAP, and client support settings.',
      icon: Icons.sync_alt_rounded,
    ),
    StrengthItem(
      title: 'Effective Communication',
      description: 'Conveying technical details clearly to both engineers and stakeholders.',
      icon: Icons.chat_bubble_outline_rounded,
    ),
    StrengthItem(
      title: 'Teamwork & Collaboration',
      description: 'Contributing dependably in cross-functional teams and shared repositories.',
      icon: Icons.groups_outlined,
    ),
    StrengthItem(
      title: 'Continuous Learning Mindset',
      description: 'Staying curious and disciplined about modern cloud and software practices.',
      icon: Icons.menu_book_rounded,
    ),
    StrengthItem(
      title: 'Time Management',
      description: 'Balancing university coursework, internships, and freelance commitments.',
      icon: Icons.schedule_rounded,
    ),
    StrengthItem(
      title: 'Customer-Centric Approach',
      description: 'Prioritizing user clarity, reliability, and timely resolution in every interaction.',
      icon: Icons.verified_user_outlined,
    ),
  ];

  // Contact & Footer
  static const String contactEyebrow = 'GET IN TOUCH';
  static const String contactTitle = 'Contact Me';
  static const String contactDescription =
      'Open to software engineering internships, entry-level opportunities, '
      'and technical collaborations.';
  static const String copyrightText =
      '© 2026 Muhammad Hanan Asad. All rights reserved.';
}
