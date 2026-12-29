import 'package:flutter/material.dart';
import '../../../core/widgets/section_heading.dart';
import '../models/course.dart';
import 'widgets/course_form.dart';
import 'widgets/course_list.dart';
import 'widgets/gpa_summary.dart';

class GpaTab extends StatefulWidget {
  const GpaTab({super.key});

  @override
  State<GpaTab> createState() => _GpaTabState();
}

class _GpaTabState extends State<GpaTab> {
  final List<Course> _courses = [];
  final _previousGpaController = TextEditingController();
  final _previousCreditsController = TextEditingController();

  @override
  void dispose() {
    _previousGpaController.dispose();
    _previousCreditsController.dispose();
    super.dispose();
  }

  void _addCourse(Course course) {
    final exists = _courses.any(
      (item) => item.code.toLowerCase() == course.code.toLowerCase(),
    );

    if (exists) {
      _showMessage('${course.code} is already in your list.');
      return;
    }

    setState(() => _courses.add(course));
    _showMessage('${course.code} added.');
  }

  void _removeCourse(Course course) {
    setState(() => _courses.remove(course));
    _showMessage('${course.code} removed.');
  }

  Future<void> _clearCourses() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear all courses?'),
        content: const Text('This will remove all courses in this calculation.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Keep courses'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Clear all'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(_courses.clear);
      _showMessage('Course list cleared.');
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ));
  }

  double? get _previousGpa {
    final text = _previousGpaController.text.trim();
    if (text.isEmpty) return null;
    return double.tryParse(text);
  }

  int? get _previousCredits {
    final text = _previousCreditsController.text.trim();
    if (text.isEmpty) return null;
    return int.tryParse(text);
  }

  String? get _previousRecordError {
    final gpaText = _previousGpaController.text.trim();
    final creditsText = _previousCreditsController.text.trim();

    if (gpaText.isEmpty && creditsText.isEmpty) return null;
    if (gpaText.isEmpty || creditsText.isEmpty) {
      return 'Enter both previous CGPA and previous credit units.';
    }

    final gpa = double.tryParse(gpaText);
    final credits = int.tryParse(creditsText);

    if (gpa == null || !gpa.isFinite || gpa < 0 || gpa > 5) {
      return 'Previous CGPA must be between 0.00 and 5.00.';
    }
    if (credits == null || credits <= 0) {
      return 'Previous credits must be a positive whole number.';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final hasPreviousInput = _previousGpaController.text.isNotEmpty ||
        _previousCreditsController.text.isNotEmpty;
    final previousError = _previousRecordError;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            title: 'GPA calculator',
            subtitle: 'Add your courses to calculate your semester GPA.',
          ),
          const SizedBox(height: 22),
          CourseForm(onSubmit: _addCourse),
          const SizedBox(height: 24),
          _PreviousRecordSection(
            gpaController: _previousGpaController,
            creditsController: _previousCreditsController,
            error: previousError,
            onChanged: () => setState(() {}),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Your courses',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
              ),
              if (_courses.isNotEmpty)
                TextButton.icon(
                  onPressed: _clearCourses,
                  icon: const Icon(Icons.delete_outline_rounded, size: 18),
                  label: const Text('Clear all'),
                ),
            ],
          ),
          const SizedBox(height: 10),
          CourseList(
            courses: _courses,
            onRemove: _removeCourse,
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: _courses.isEmpty
                ? const SizedBox.shrink()
                : Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: GpaSummary(
                      courses: _courses,
                      previousGpa: previousError == null
                          ? (_previousGpa ?? 0)
                          : 0,
                      previousCredits: previousError == null
                          ? (_previousCredits ?? 0)
                          : 0,
                      hasPreviousRecord:
                          hasPreviousInput && previousError == null,
                      previousRecordError: previousError,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _PreviousRecordSection extends StatelessWidget {
  const _PreviousRecordSection({
    required this.gpaController,
    required this.creditsController,
    required this.error,
    required this.onChanged,
  });

  final TextEditingController gpaController;
  final TextEditingController creditsController;
  final String? error;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Previous academic record',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 5),
        const Text(
          'Optional. Add your previous CGPA and completed credits '
          'to calculate your cumulative CGPA.',
          style: TextStyle(color: Color(0xFF778198), height: 1.4),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: gpaController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Previous CGPA',
                  hintText: 'e.g. 4.20',
                ),
                onChanged: (_) => onChanged(),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: creditsController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Previous credits',
                  hintText: 'e.g. 40',
                ),
                onChanged: (_) => onChanged(),
              ),
            ),
          ],
        ),
        if (error != null) ...[
          const SizedBox(height: 8),
          Text(
            error!,
            style: TextStyle(
              color: Theme.of(context).colorScheme.error,
              fontSize: 12,
            ),
          ),
        ],
      ],
    );
  }
}
