import '../models/grade.dart';

// Philippine Grading Scale (CHED/DepEd basis)
const List<GradeScale> gradeScale = [
  GradeScale(
    grade: 1.0,
    minPercent: 97,
    maxPercent: 100,
    description: 'Excellent',
  ),
  GradeScale(
    grade: 1.25,
    minPercent: 94,
    maxPercent: 96,
    description: 'Excellent',
  ),
  GradeScale(
    grade: 1.5,
    minPercent: 91,
    maxPercent: 93,
    description: 'Very Good',
  ),
  GradeScale(
    grade: 1.75,
    minPercent: 88,
    maxPercent: 90,
    description: 'Very Good',
  ),
  GradeScale(grade: 2.0, minPercent: 85, maxPercent: 87, description: 'Good'),
  GradeScale(grade: 2.25, minPercent: 82, maxPercent: 84, description: 'Good'),
  GradeScale(
    grade: 2.5,
    minPercent: 79,
    maxPercent: 81,
    description: 'Satisfactory',
  ),
  GradeScale(
    grade: 2.75,
    minPercent: 76,
    maxPercent: 78,
    description: 'Satisfactory',
  ),
  GradeScale(
    grade: 3.0,
    minPercent: 75,
    maxPercent: 75,
    description: 'Passing',
  ),
  GradeScale(grade: 5.0, minPercent: 0, maxPercent: 74, description: 'Failed'),
];

double percentageToGrade(double percentage) {
  if (percentage < 0 || percentage > 100) return 5.0;

  try {
    final scale = gradeScale.firstWhere(
      (s) => percentage >= s.minPercent && percentage <= s.maxPercent,
    );
    return scale.grade;
  } catch (e) {
    return 5.0;
  }
}

GWAResult calculateGWA(List<Subject> subjects, String mode) {
  final results = subjects.map((subject) {
    final equivalentGrade = mode == 'percentage'
        ? percentageToGrade(subject.grade)
        : subject.grade;

    final weightedPoints = equivalentGrade * subject.units;

    return GradeResult(
      subject: subject,
      equivalentGrade: equivalentGrade,
      weightedPoints: weightedPoints,
    );
  }).toList();

  final totalUnits = subjects.fold<double>(0, (sum, s) => sum + s.units);
  final totalWeightedPoints = results.fold<double>(
    0,
    (sum, r) => sum + r.weightedPoints,
  );

  final gwa = totalUnits > 0 ? totalWeightedPoints / totalUnits : 0.0;

  return GWAResult(
    gwa: double.parse(gwa.toStringAsFixed(2)), // Round to 2 decimal places
    totalUnits: totalUnits,
    results: results,
  );
}

String getGradeDescription(double grade) {
  try {
    final scale = gradeScale.firstWhere(
      (s) =>
          s.grade == grade ||
          (grade >= s.grade - 0.12 && grade <= s.grade + 0.12),
    );
    return scale.description;
  } catch (e) {
    return 'N/A';
  }
}
