import 'package:flutter/material.dart';
import '../../models/course.dart';

class CourseList extends StatelessWidget {
  const CourseList({
    required this.courses,
    required this.onRemove,
    super.key,
  });

  final List<Course> courses;
  final ValueChanged<Course> onRemove;

  @override
  Widget build(BuildContext context) {
    if (courses.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE9EDF5)),
        ),
        child: const Column(
          children: [
            Icon(Icons.library_books_outlined,
                size: 38, color: Color(0xFF9AA4B8)),
            SizedBox(height: 10),
            Text('No courses added yet',
                style: TextStyle(fontWeight: FontWeight.w700)),
            SizedBox(height: 4),
            Text('Your courses will appear here.',
                style: TextStyle(color: Color(0xFF778198))),
          ],
        ),
      );
    }

    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      child: Column(
        children: [
          for (final course in courses)
            Padding(
              key: ValueKey(course.code),
              padding: const EdgeInsets.only(bottom: 9),
              child: Dismissible(
                key: ValueKey('dismiss-${course.code}'),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.delete_outline, color: Colors.red),
                ),
                onDismissed: (_) => onRemove(course),
                child: Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 4,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFFE8EDFF),
                      child: Text(
                        course.grade,
                        style: const TextStyle(
                          color: Color(0xFF3659D9),
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    title: Text(
                      course.code,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    subtitle: Text(
                      '${course.creditUnits} credits  •  '
                      '${course.weightedPoints.toStringAsFixed(1)} weighted points',
                    ),
                    trailing: IconButton(
                      tooltip: 'Remove course',
                      onPressed: () => onRemove(course),
                      icon: const Icon(Icons.delete_outline_rounded),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
