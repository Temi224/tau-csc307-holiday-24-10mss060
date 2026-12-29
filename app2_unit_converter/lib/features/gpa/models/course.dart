class Course {
  const Course({
    required this.code,
    required this.creditUnits,
    required this.grade,
  });

  final String code;
  final int creditUnits;
  final String grade;

  double get gradePoint {
    const points = {
      'A': 5.0,
      'B': 4.0,
      'C': 3.0,
      'D': 2.0,
      'E': 1.0,
      'F': 0.0,
    };
    return points[grade] ?? 0;
  }

  double get weightedPoints => creditUnits * gradePoint;
}

class GpaCalculator {
  static int totalCredits(List<Course> courses) =>
      courses.fold(0, (sum, course) => sum + course.creditUnits);

  static double totalWeightedPoints(List<Course> courses) =>
      courses.fold(0, (sum, course) => sum + course.weightedPoints);

  static double semesterGpa(List<Course> courses) {
    final credits = totalCredits(courses);
    if (credits == 0) return 0;
    return totalWeightedPoints(courses) / credits;
  }

  static double cumulativeGpa({
    required List<Course> currentCourses,
    required double previousGpa,
    required int previousCredits,
  }) {
    final currentCredits = totalCredits(currentCourses);
    final allCredits = previousCredits + currentCredits;
    if (allCredits == 0) return 0;

    final previousWeightedPoints = previousGpa * previousCredits;
    final currentWeightedPoints = totalWeightedPoints(currentCourses);

    return (previousWeightedPoints + currentWeightedPoints) / allCredits;
  }
}
