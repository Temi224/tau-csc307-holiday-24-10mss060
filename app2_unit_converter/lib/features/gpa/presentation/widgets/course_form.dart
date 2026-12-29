import 'package:flutter/material.dart';
import '../../../../core/widgets/app_card.dart';
import '../../models/course.dart';

class CourseForm extends StatefulWidget {
  const CourseForm({required this.onSubmit, super.key});

  final ValueChanged<Course> onSubmit;

  @override
  State<CourseForm> createState() => _CourseFormState();
}

class _CourseFormState extends State<CourseForm> {
  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();
  final _creditsController = TextEditingController();
  String _grade = 'A';

  @override
  void dispose() {
    _codeController.dispose();
    _creditsController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    widget.onSubmit(
      Course(
        code: _codeController.text.trim().toUpperCase(),
        creditUnits: int.parse(_creditsController.text.trim()),
        grade: _grade,
      ),
    );

    _codeController.clear();
    _creditsController.clear();
    setState(() => _grade = 'A');
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Add a course',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _codeController,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(
                labelText: 'Course code',
                hintText: 'e.g. SEN301',
                prefixIcon: Icon(Icons.menu_book_rounded),
              ),
              validator: (value) {
                final code = value?.trim() ?? '';
                if (code.isEmpty) return 'Course code is required.';
                if (code.length < 3) return 'Enter a valid course code.';
                return null;
              },
            ),
            const SizedBox(height: 13),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _creditsController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Credit units',
                      hintText: 'e.g. 3',
                      prefixIcon: Icon(Icons.numbers_rounded),
                    ),
                    validator: (value) {
                      final credits = int.tryParse(value?.trim() ?? '');
                      if (value == null || value.trim().isEmpty) {
                        return 'Required.';
                      }
                      if (credits == null) return 'Whole numbers only.';
                      if (credits <= 0) return 'Must be above zero.';
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _grade,
                    decoration: const InputDecoration(
                      labelText: 'Grade',
                      prefixIcon: Icon(Icons.grade_rounded),
                    ),
                    items: ['A', 'B', 'C', 'D', 'E', 'F']
                        .map((grade) => DropdownMenuItem(
                              value: grade,
                              child: Text(grade),
                            ))
                        .toList(),
                    onChanged: (value) {
                      if (value != null) setState(() => _grade = value);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add course'),
            ),
          ],
        ),
      ),
    );
  }
}
