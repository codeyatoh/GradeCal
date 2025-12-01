import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../models/grade.dart';
import '../theme/app_theme.dart';

class SubjectRow extends StatefulWidget {
  final Subject subject;
  final String mode;
  final Function(Subject) onChange;
  final VoidCallback onDelete;
  final int index;

  const SubjectRow({
    super.key,
    required this.subject,
    required this.mode,
    required this.onChange,
    required this.onDelete,
    required this.index,
  });

  @override
  State<SubjectRow> createState() => _SubjectRowState();
}

class _SubjectRowState extends State<SubjectRow>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _opacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _slide = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    Future.delayed(Duration(milliseconds: widget.index * 50), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Format grade display based on mode
  /// Percentage mode: show as whole number if no decimals (90 instead of 90.0)
  /// Direct grade mode: show with decimals (2.5)
  String _formatGradeDisplay(double grade) {
    if (widget.mode == 'percentage') {
      // For percentage, show whole number if it's a whole number
      if (grade == grade.roundToDouble()) {
        return grade.toInt().toString();
      }
      return grade.toString();
    } else {
      // For direct grade, always show with appropriate precision
      return grade.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _slide,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppTheme.border),
            borderRadius: BorderRadius.circular(16), // rounded-2xl
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  children: [
                    // Subject Name
                    TextField(
                      controller:
                          TextEditingController(text: widget.subject.name)
                            ..selection = TextSelection.fromPosition(
                              TextPosition(offset: widget.subject.name.length),
                            ),
                      onChanged: (value) {
                        widget.onChange(widget.subject.copyWith(name: value));
                      },
                      decoration: const InputDecoration(
                        hintText: 'Subject name',
                        hintStyle: TextStyle(
                          color: Color(0xFF9CA3AF),
                        ), // gray-400
                      ),
                      style: AppTheme.poppins.copyWith(color: Colors.black),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 4,
                                  bottom: 6,
                                ),
                                child: Text(
                                  'Units',
                                  style: AppTheme.poppins.copyWith(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF4B5563), // gray-600
                                  ),
                                ),
                              ),
                              TextField(
                                controller: TextEditingController(
                                  text: widget.subject.units == 0
                                      ? ''
                                      : widget.subject.units.toString(),
                                )..selection = TextSelection.fromPosition(
                                    TextPosition(
                                      offset: (widget.subject.units == 0
                                              ? ''
                                              : widget.subject.units.toString())
                                          .length,
                                    ),
                                  ),
                                onChanged: (value) {
                                  widget.onChange(
                                    widget.subject.copyWith(
                                      units: double.tryParse(value) ?? 0,
                                    ),
                                  );
                                },
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                decoration: const InputDecoration(
                                  hintText: '3',
                                ),
                                style: AppTheme.poppins.copyWith(
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 4,
                                  bottom: 6,
                                ),
                                child: Text(
                                  widget.mode == 'percentage'
                                      ? 'Grade (%)'
                                      : 'Grade (1.0-5.0)',
                                  style: AppTheme.poppins.copyWith(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF4B5563), // gray-600
                                  ),
                                ),
                              ),
                              TextField(
                                controller: TextEditingController(
                                  text: widget.subject.grade == 0
                                      ? ''
                                      : _formatGradeDisplay(
                                          widget.subject.grade),
                                )..selection = TextSelection.fromPosition(
                                    TextPosition(
                                      offset: (widget.subject.grade == 0
                                              ? ''
                                              : _formatGradeDisplay(
                                                  widget.subject.grade))
                                          .length,
                                    ),
                                  ),
                                onChanged: (value) {
                                  // Parse and validate input
                                  final parsedValue = double.tryParse(value);
                                  if (parsedValue == null) {
                                    // Allow empty or invalid during typing
                                    widget.onChange(
                                      widget.subject.copyWith(grade: 0),
                                    );
                                    return;
                                  }

                                  // Validate based on mode
                                  double validatedGrade = parsedValue;
                                  if (widget.mode == 'percentage') {
                                    // Percentage mode: 0-100
                                    if (parsedValue > 100) {
                                      validatedGrade = 100;
                                    } else if (parsedValue < 0) {
                                      validatedGrade = 0;
                                    }
                                  } else {
                                    // Direct grade mode: 0-5.0
                                    if (parsedValue > 5.0) {
                                      validatedGrade = 5.0;
                                    } else if (parsedValue < 0) {
                                      validatedGrade = 0;
                                    }
                                  }

                                  widget.onChange(
                                    widget.subject.copyWith(
                                      grade: validatedGrade,
                                    ),
                                  );
                                },
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                decoration: InputDecoration(
                                  hintText: widget.mode == 'percentage'
                                      ? '85'
                                      : '2.0',
                                ),
                                style: AppTheme.poppins.copyWith(
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              // Delete Button
              Material(
                color: const Color(0xFFF3F4F6), // gray-100
                borderRadius: BorderRadius.circular(12), // rounded-xl
                child: InkWell(
                  onTap: widget.onDelete,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    child: const Icon(
                      LucideIcons.trash2,
                      size: 20,
                      color: Color(0xFF374151), // gray-700
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
