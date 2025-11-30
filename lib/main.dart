import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'models/grade.dart';
import 'screens/calculator_screen.dart';
import 'screens/results_screen.dart';
import 'theme/app_theme.dart';
import 'utils/grade_calculator.dart';
import 'widgets/splash_screen.dart';

void main() {
  runApp(const GradeCalApp());
}

class GradeCalApp extends StatelessWidget {
  const GradeCalApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Set system status bar style
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return MaterialApp(
      title: 'GradeCalc',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const AppScaffold(),
    );
  }
}

class AppScaffold extends StatefulWidget {
  const AppScaffold({super.key});

  @override
  State<AppScaffold> createState() => _AppScaffoldState();
}

class _AppScaffoldState extends State<AppScaffold> {
  bool _showSplash = true;
  String _view = 'calculator'; // 'calculator' | 'results'
  GWAResult? _result;
  String _mode = 'percentage';

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 4000), () {
      if (mounted) {
        setState(() {
          _showSplash = false;
        });
      }
    });
  }

  void _handleCalculate(List<Subject> subjects, String selectedMode) {
    final gwaResult = calculateGWA(subjects, selectedMode);
    setState(() {
      _result = gwaResult;
      _mode = selectedMode;
      _view = 'results';
    });
  }

  void _handleBack() {
    setState(() {
      _view = 'calculator';
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_showSplash) {
      return const SplashScreen();
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: _view == 'calculator'
          ? CalculatorScreen(onCalculate: _handleCalculate)
          : ResultsScreen(result: _result!, mode: _mode, onBack: _handleBack),
    );
  }
}
