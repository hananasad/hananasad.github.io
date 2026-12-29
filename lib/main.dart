import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'pages/portfolio_page.dart';

void main() {
  runApp(const PortfolioApp());
}

/// Root Flutter Web application for Muhammad Hanan Asad's portfolio.
class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Muhammad Hanan Asad — Portfolio',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const PortfolioPage(),
    );
  }
}
