class Subject {
  String id;
  String name;
  double units;
  double grade; // Either percentage (0-100) or direct grade (1.0-5.0)

  Subject({
    required this.id,
    required this.name,
    required this.units,
    required this.grade,
  });

  Subject copyWith({String? id, String? name, double? units, double? grade}) {
    return Subject(
      id: id ?? this.id,
      name: name ?? this.name,
      units: units ?? this.units,
      grade: grade ?? this.grade,
    );
  }
}

class GradeResult {
  final Subject subject;
  final double equivalentGrade; // 1.0-5.0 scale
  final double weightedPoints; // grade × units

  GradeResult({
    required this.subject,
    required this.equivalentGrade,
    required this.weightedPoints,
  });
}

class GWAResult {
  final double gwa;
  final double totalUnits;
  final List<GradeResult> results;

  GWAResult({
    required this.gwa,
    required this.totalUnits,
    required this.results,
  });
}

class GradeScale {
  final double grade;
  final double minPercent;
  final double maxPercent;
  final String description;

  const GradeScale({
    required this.grade,
    required this.minPercent,
    required this.maxPercent,
    required this.description,
  });
}
