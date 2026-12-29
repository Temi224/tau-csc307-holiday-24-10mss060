import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../features/converter/presentation/converter_tab.dart';
import '../features/gpa/presentation/gpa_tab.dart';

class SmartCalculatorApp extends StatelessWidget {
  const SmartCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Student Calculator',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const CalculatorHomePage(),
    );
  }
}

class CalculatorHomePage extends StatelessWidget {
  const CalculatorHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Student Toolkit'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.swap_horiz_rounded), text: 'Converter'),
              Tab(icon: Icon(Icons.school_rounded), text: 'GPA Calculator'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ConverterTab(),
            GpaTab(),
          ],
        ),
      ),
    );
  }
}
