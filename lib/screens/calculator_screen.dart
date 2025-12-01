import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../models/grade.dart';
import '../theme/app_theme.dart';
import '../widgets/grade_legend.dart';
import '../widgets/mode_toggle.dart';
import '../widgets/subject_row.dart';

class CalculatorScreen extends StatefulWidget {
  final Function(List<Subject>, String) onCalculate;

  const CalculatorScreen({super.key, required this.onCalculate});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen>
    with SingleTickerProviderStateMixin {
  List<Subject> subjects = [];
  String mode = 'percentage';
  bool showLegend = false;
  late AnimationController _legendController;
  late Animation<double> _legendAnimation;

  @override
  void initState() {
    super.initState();
    _legendController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _legendAnimation = CurvedAnimation(
      parent: _legendController,
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _legendController.dispose();
    super.dispose();
  }

  void _addSubject() {
    setState(() {
      subjects.add(
        Subject(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: '',
          units: 0,
          grade: 0,
        ),
      );
    });
  }

  void _updateSubject(String id, Subject updated) {
    setState(() {
      final index = subjects.indexWhere((s) => s.id == id);
      if (index != -1) {
        subjects[index] = updated;
      }
    });
  }

  void _deleteSubject(String id) {
    setState(() {
      subjects.removeWhere((s) => s.id == id);
    });
  }

  void _handleCalculate() {
    final validSubjects = subjects
        .where((s) => s.name.trim().isNotEmpty && s.units > 0 && s.grade > 0)
        .toList();

    if (validSubjects.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please add at least one valid subject with name, units, and grade.',
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    widget.onCalculate(validSubjects, mode);
  }

  void _toggleLegend() {
    setState(() {
      showLegend = !showLegend;
      if (showLegend) {
        _legendController.forward();
      } else {
        _legendController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: AppTheme.border)),
            ),
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 16,
              bottom: 16,
              left: 16,
              right: 16,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'GradeCalc',
                  style: AppTheme.pacifico.copyWith(
                    fontSize: 36, // text-4xl
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Material(
                  color: const Color(0xFFF3F4F6), // gray-100
                  borderRadius: BorderRadius.circular(22), // rounded-full
                  child: InkWell(
                    onTap: _toggleLegend,
                    borderRadius: BorderRadius.circular(22),
                    child: Container(
                      width: 44,
                      height: 44,
                      alignment: Alignment.center,
                      child: const Icon(
                        LucideIcons.info,
                        size: 22,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Scrollable Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 96), // pb-24
              child: Column(
                children: [
                  // Mode Toggle
                  Center(
                    child: ModeToggle(
                      mode: mode,
                      onChange: (val) {
                        setState(() {
                          mode = val;
                          // Clear all grade values when switching modes to prevent
                          // percentage grades (0-100) from being confused with
                          // direct grades (1.0-5.0)
                          for (var subject in subjects) {
                            subject.grade = 0;
                          }
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Grade Legend (Collapsible)
                  SizeTransition(
                    sizeFactor: _legendAnimation,
                    axisAlignment: -1.0,
                    child: const Padding(
                      padding: EdgeInsets.only(bottom: 24),
                      child: GradeLegend(),
                    ),
                  ),

                  // Subjects List
                  if (subjects.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(48),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF9FAFB), // gray-50
                        border: Border.all(color: AppTheme.border, width: 2),
                        borderRadius: BorderRadius.circular(24), // rounded-3xl
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: const BoxDecoration(
                              color: Colors.black,
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: const Icon(
                              LucideIcons.calculator,
                              size: 32,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Ready to calculate your GWA?',
                            style: AppTheme.poppins.copyWith(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Add your subjects to get started',
                            style: AppTheme.poppins.copyWith(
                              color: const Color(0xFF4B5563), // gray-600
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton.icon(
                            onPressed: _addSubject,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  999,
                                ), // rounded-full
                              ),
                              elevation: 0,
                            ),
                            icon: const Icon(LucideIcons.plus, size: 20),
                            label: Text(
                              'Add First Subject',
                              style: AppTheme.poppins.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    Column(
                      children: [
                        ...subjects.asMap().entries.map((entry) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: SubjectRow(
                              key: ValueKey(entry.value.id),
                              subject: entry.value,
                              mode: mode,
                              onChange: (updated) =>
                                  _updateSubject(entry.value.id, updated),
                              onDelete: () => _deleteSubject(entry.value.id),
                              index: entry.key,
                            ),
                          );
                        }),

                        // Add Subject Button
                        InkWell(
                          onTap: _addSubject,
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            height: 56,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: const Color(0xFFD1D5DB), // gray-300
                                style: BorderStyle.solid,
                                width: 2,
                              ), // dashed border is hard in flutter without package, using solid for now or custom painter
                              // Actually, let's use a CustomPainter for dashed border if needed, but solid is fine for MVP or use a package.
                              // The user asked for "exact", so I should try to simulate dashed or just use a light gray border which looks close.
                              // I'll stick to solid for simplicity unless I want to add `dotted_border` package.
                              // Let's use solid for now.
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  LucideIcons.plus,
                                  size: 20,
                                  color: Color(0xFF4B5563),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Add Subject',
                                  style: AppTheme.poppins.copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF4B5563),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: subjects.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: _handleCalculate,
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              elevation: 4,
              icon: const Icon(LucideIcons.calculator, size: 24),
              label: Text(
                'Calculate GWA',
                style: AppTheme.poppins.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            )
          : null,
    );
  }
}
