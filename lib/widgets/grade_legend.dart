import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../models/grade.dart';
import '../utils/grade_calculator.dart';
import '../theme/app_theme.dart';

class GradeLegend extends StatelessWidget {
  const GradeLegend({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB), // gray-50
        border: Border.all(color: AppTheme.border),
        borderRadius: BorderRadius.circular(16), // rounded-2xl
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(LucideIcons.info, size: 20, color: Colors.black),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Philippine Grading Scale',
                  style: AppTheme.poppins.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...gradeScale.map((scale) => _buildScaleItem(scale)),
        ],
      ),
    );
  }

  Widget _buildScaleItem(GradeScale scale) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppTheme.border),
        borderRadius: BorderRadius.circular(12), // rounded-xl
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              scale.grade.toStringAsFixed(2),
              style: AppTheme.poppins.copyWith(
                fontWeight: FontWeight.w600,
                color: Colors.black,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Text(
              scale.minPercent == scale.maxPercent
                  ? '${scale.minPercent.toInt()}%'
                  : '${scale.minPercent.toInt()}-${scale.maxPercent.toInt()}%',
              textAlign: TextAlign.center,
              style: AppTheme.poppins.copyWith(
                color: const Color(0xFF4B5563), // gray-600
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Text(
              scale.description,
              textAlign: TextAlign.right,
              style: AppTheme.poppins.copyWith(
                color: const Color(0xFF6B7280), // gray-500
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
