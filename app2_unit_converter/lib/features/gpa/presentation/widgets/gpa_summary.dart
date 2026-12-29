import 'package:flutter/material.dart';
import '../../models/course.dart';

class GpaSummary extends StatelessWidget {
  const GpaSummary({
    required this.courses,
    required this.previousGpa,
    required this.previousCredits,
    required this.hasPreviousRecord,
    required this.previousRecordError,
    super.key,
  });

  final List<Course> courses;
  final double previousGpa;
  final int previousCredits;
  final bool hasPreviousRecord;
  final String? previousRecordError;

  @override
  Widget build(BuildContext context) {
    final semester = GpaCalculator.semesterGpa(courses);
    final cumulative = GpaCalculator.cumulativeGpa(
      currentCourses: courses,
      previousGpa: previousGpa,
      previousCredits: previousCredits,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF243FAF), Color(0xFF5275F0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'ACADEMIC OVERVIEW',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 11,
              letterSpacing: 1.2,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _Score(
                  label: 'Semester GPA',
                  value: semester,
                ),
              ),
              Container(width: 1, height: 62, color: Colors.white24),
              Expanded(
                child: _Score(
                  label: 'Cumulative CGPA',
                  value: cumulative,
                ),
              ),
            ],
          ),
          if (previousRecordError != null) ...[
            const SizedBox(height: 12),
            Text(
              previousRecordError!,
              style: const TextStyle(color: Colors.white),
            ),
          ] else ...[
            const SizedBox(height: 18),
            const Divider(color: Colors.white24),
            const SizedBox(height: 12),
            Wrap(
              spacing: 22,
              runSpacing: 12,
              children: [
                _Metric(
                  label: 'Courses',
                  value: '${courses.length}',
                ),
                _Metric(
                  label: 'Current credits',
                  value: '${GpaCalculator.totalCredits(courses)}',
                ),
                _Metric(
                  label: 'Weighted points',
                  value: GpaCalculator.totalWeightedPoints(courses)
                      .toStringAsFixed(1),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              hasPreviousRecord
                  ? 'Cumulative result includes your previous academic record.'
                  : 'Cumulative result currently reflects this semester only.',
              style: const TextStyle(color: Colors.white70, fontSize: 11),
            ),
          ],
        ],
      ),
    );
  }
}

class _Score extends StatelessWidget {
  const _Score({required this.label, required this.value});

  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70)),
        const SizedBox(height: 5),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: value),
          duration: const Duration(milliseconds: 650),
          curve: Curves.easeOutCubic,
          builder: (context, animatedValue, _) => Text(
            animatedValue.toStringAsFixed(2),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        const Text('/ 5.00', style: TextStyle(color: Colors.white70)),
      ],
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
