import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/core/constants/app_links.dart';
import 'package:portfolio/core/constants/portfolio_data.dart';
import 'package:portfolio/main.dart';

void main() {
  group('PortfolioData & AppLinks verification', () {
    test('contains confirmed GitHub, LinkedIn, and CV paths', () {
      expect(AppLinks.githubUrl, 'https://github.com/hananasad');
      expect(
        AppLinks.linkedInUrl,
        'https://www.linkedin.com/in/muhammad-hanan-asad-83b06728b/',
      );
      expect(AppLinks.cvAssetPath, 'cv/Muhammad_Hanan_Asad_CV.pdf');
    });
    test('contains verified FFC and Freelance experience entries', () {
      expect(PortfolioData.experienceItems.length, 2);

      final ffc = PortfolioData.experienceItems[0];
      expect(ffc.role, 'SAP Intern');
      expect(ffc.company, 'Fauji Fertilizer Company (FFC)');
      expect(ffc.highlights.join(' '), contains('Order-to-Cash (O2C)'));
      expect(ffc.highlights.join(' '), contains('SAP S/4HANA IDES'));

      final freelance = PortfolioData.experienceItems[1];
      expect(freelance.role, 'Freelance Customer Experience Support');
      expect(freelance.highlights.join(' '), contains('Shopify'));
      expect(freelance.highlights.join(' '), contains('Gorgias'));
      expect(freelance.highlights.join(' '), contains('CommsLayer'));
    });

    test('contains 5 skill categories and 8 strengths', () {
      expect(PortfolioData.skillCategories.length, 5);
      expect(PortfolioData.strengthItems.length, 8);
    });
  });

  group('Full portfolio UI & responsiveness', () {
    testWidgets('desktop renders all 6 sections without overflow', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const PortfolioApp());
      await tester.pumpAndSettle();

      // Hero
      expect(find.text('Muhammad Hanan Asad'), findsOneWidget);
      expect(find.text('Computer Science Student'), findsOneWidget);
      expect(find.text('View CV'), findsOneWidget);

      // Education & Experience
      expect(find.text('BS Computer Science'), findsOneWidget);
      expect(find.text('SAP Intern'), findsOneWidget);
      expect(find.text('Freelance Customer Experience Support'), findsOneWidget);

      // Skills & Strengths
      expect(find.text('Technical Skills'), findsOneWidget);
      expect(find.text('Problem-Solving'), findsOneWidget);
      expect(find.text('Customer-Centric Approach'), findsOneWidget);

      // Contact & Footer
      expect(find.text('Send Message'), findsOneWidget);
      expect(find.text('Back to Top'), findsOneWidget);
    });

    testWidgets('skills filter pills filter skill categories', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const PortfolioApp());
      await tester.pumpAndSettle();

      expect(find.text('Google Antigravity'), findsOneWidget);
      expect(find.text('AWS EC2'), findsOneWidget);

      await tester.ensureVisible(find.text('DevOps & Cloud').first);
      await tester.tap(find.text('DevOps & Cloud').first);
      await tester.pumpAndSettle();

      expect(find.text('AWS EC2'), findsOneWidget);
      expect(find.text('Google Antigravity'), findsNothing);
    });

    testWidgets('contact form validates empty fields on submit', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const PortfolioApp());
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Send Message'));
      await tester.tap(find.text('Send Message'));
      await tester.pumpAndSettle();

      expect(find.text('Full Name is required.'), findsOneWidget);
      expect(find.text('Email Address is required.'), findsOneWidget);
      expect(find.text('Subject is required.'), findsOneWidget);
      expect(find.text('Message is required.'), findsOneWidget);
    });

    testWidgets('tablet layout renders without overflow', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(768, 1024);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const PortfolioApp());
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.menu_rounded), findsOneWidget);
      expect(find.text('Muhammad Hanan Asad'), findsOneWidget);
    });

    testWidgets('mobile layout renders without overflow and opens drawer', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const PortfolioApp());
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.menu_rounded));
      await tester.pumpAndSettle();

      expect(find.text('Hire Me'), findsOneWidget);
    });
  });
}
