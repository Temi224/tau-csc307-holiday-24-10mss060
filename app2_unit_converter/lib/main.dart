
import 'package:flutter/material.dart';

void main() {
  runApp(const SmartCalculatorApp());
}

// --------------------------------------------------
// APP
// --------------------------------------------------

class SmartCalculatorApp extends StatelessWidget {
  const SmartCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Student Calculator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF6F8FC),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
        ),
      ),
      home: const CalculatorHomePage(),
    );
  }
}

// --------------------------------------------------
// HOME PAGE AND NAVIGATION
// --------------------------------------------------

class CalculatorHomePage extends StatefulWidget {
  const CalculatorHomePage({super.key});

  @override
  State<CalculatorHomePage> createState() =>
      _CalculatorHomePageState();
}

class _CalculatorHomePageState extends State<CalculatorHomePage> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    UnitConverterTab(),
    CgpaCalculatorTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedIndex == 0
              ? 'Smart Unit Converter'
              : 'Quick CGPA Calculator',
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: pages,
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.swap_horiz),
            label: 'Converter',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: 'CGPA',
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// UNIT CONVERTER
// --------------------------------------------------

class UnitConverterTab extends StatefulWidget {
  const UnitConverterTab({super.key});

  @override
  State<UnitConverterTab> createState() =>
      _UnitConverterTabState();
}

class _UnitConverterTabState extends State<UnitConverterTab> {
  final TextEditingController valueController =
      TextEditingController();

  String selectedCategory = 'Temperature';
  String fromUnit = 'Celsius';
  String toUnit = 'Fahrenheit';
  String result = '';

  final Map<String, List<String>> units = {
    'Temperature': ['Celsius', 'Fahrenheit'],
    'Length': ['Metres', 'Centimetres', 'Feet'],
    'Weight': ['Kilograms', 'Pounds'],
  };

  @override
  void dispose() {
    valueController.dispose();
    super.dispose();
  }

  void changeCategory(String? category) {
    if (category == null) return;

    setState(() {
      selectedCategory = category;
      fromUnit = units[category]![0];
      toUnit = units[category]![1];
      result = '';
    });
  }

  double convert(double value) {

    if (fromUnit == toUnit) {
      return value;
    }

    if (selectedCategory == 'Temperature') {
      if (fromUnit == 'Celsius') {
        return (value * 9 / 5) + 32;
      }
      return (value - 32) * 5 / 9;
    }

    if (selectedCategory == 'Length') {
      double metres = value;

      if (fromUnit == 'Centimetres') {
        metres = value / 100;
      } else if (fromUnit == 'Feet') {
        metres = value * 0.3048;
      }

      if (toUnit == 'Centimetres') return metres * 100;
      if (toUnit == 'Feet') return metres / 0.3048;
      return metres;
    }

    double kilograms = value;

    if (fromUnit == 'Pounds') {
      kilograms = value / 2.20462;
    }

    if (toUnit == 'Pounds') {
      return kilograms * 2.20462;
    }

    return kilograms;
  }

  void performConversion() {
    final input = double.tryParse(valueController.text.trim());

    if (input == null) {
      setState(() {
        result = 'Please enter a valid number.';
      });
      return;
    }

    if (selectedCategory != 'Temperature' && input < 0) {
      setState(() {
        result = 'This category does not accept negative values.';
      });
      return;
    }

    final convertedValue = convert(input);

    setState(() {
      result =
          '${convertedValue.toStringAsFixed(2)} $toUnit';
    });
  }

  @override
  Widget build(BuildContext context) {
    final availableUnits = units[selectedCategory]!;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Convert units easily',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Choose a category, enter a value and convert.',
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 24),

          const Text(
            'Conversion category',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: selectedCategory,
            isExpanded: true,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.category),
            ),
            items: units.keys.map((category) {
              return DropdownMenuItem(
                value: category,
                child: Text(category),
              );
            }).toList(),
            onChanged: changeCategory,
          ),

          const SizedBox(height: 20),

          const Text(
            'Value to convert',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: valueController,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
              signed: true,
            ),
            decoration: const InputDecoration(
              hintText: 'Enter a value',
              prefixIcon: Icon(Icons.edit),
            ),
            onChanged: (_) {
              if (result.isNotEmpty) {
                setState(() {
                  result = '';
                });
              }
            },
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'From',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: fromUnit,
                      isExpanded: true,
                      items: availableUnits.map((unit) {
                        return DropdownMenuItem(
                          value: unit,
                          child: Text(unit),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value == null) return;
                        setState(() {
                          fromUnit = value;
                          result = '';
                        });
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'To',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: toUnit,
                      isExpanded: true,
                      items: availableUnits.map((unit) {
                        return DropdownMenuItem(
                          value: unit,
                          child: Text(unit),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value == null) return;
                        setState(() {
                          toUnit = value;
                          result = '';
                        });
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: performConversion,
              icon: const Icon(Icons.calculate),
              label: const Text('Convert'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
            ),
          ),

          if (result.isNotEmpty) ...[
            const SizedBox(height: 24),
            Card(
              color: Colors.blue.shade50,
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      color: Colors.blue.shade700,
                      size: 30,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Conversion result',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            result,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: result.startsWith('Please') ||
                                      result.startsWith('This')
                                  ? Colors.red
                                  : Colors.blue.shade800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// --------------------------------------------------
// COURSE MODEL
// --------------------------------------------------

class Course {
  final String code;
  final int creditUnit;
  final String grade;

  const Course({
    required this.code,
    required this.creditUnit,
    required this.grade,
  });

  double get gradePoint {
    switch (grade) {
      case 'A':
        return 5;
      case 'B':
        return 4;
      case 'C':
        return 3;
      case 'D':
        return 2;
      case 'E':
        return 1;
      default:
        return 0;
    }
  }

  double get weightedPoint => creditUnit * gradePoint;
}

// --------------------------------------------------
// CGPA CALCULATOR
// --------------------------------------------------

class CgpaCalculatorTab extends StatefulWidget {
  const CgpaCalculatorTab({super.key});

  @override
  State<CgpaCalculatorTab> createState() =>
      _CgpaCalculatorTabState();
}

class _CgpaCalculatorTabState extends State<CgpaCalculatorTab> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController courseController =
      TextEditingController();

  final TextEditingController creditController =
      TextEditingController();

  final TextEditingController previousCgpaController =
      TextEditingController();

  final TextEditingController previousCreditsController =
      TextEditingController();

  String selectedGrade = 'A';

  final List<String> grades = ['A', 'B', 'C', 'D', 'E', 'F'];

  final List<Course> courses = [];

  @override
  void dispose() {
    courseController.dispose();
    creditController.dispose();
    previousCgpaController.dispose();
    previousCreditsController.dispose();
    super.dispose();
  }

  int get totalCreditUnits {
    return courses.fold(
      0,
      (total, course) => total + course.creditUnit,
    );
  }

  double get totalWeightedPoints {
    return courses.fold(
      0,
      (total, course) => total + course.weightedPoint,
    );
  }

  double get semesterGpa {
    if (totalCreditUnits == 0) return 0;
    return totalWeightedPoints / totalCreditUnits;
  }

  bool get hasPreviousData {
    return previousCgpaController.text.trim().isNotEmpty ||
        previousCreditsController.text.trim().isNotEmpty;
  }

  String? get previousDataError {
    final cgpaText = previousCgpaController.text.trim();
    final creditsText = previousCreditsController.text.trim();

    if (cgpaText.isEmpty && creditsText.isEmpty) {
      return null;
    }

    if (cgpaText.isEmpty || creditsText.isEmpty) {
      return 'Enter both previous CGPA and previous credit units.';
    }

    final previousCgpa = double.tryParse(cgpaText);
    final previousCredits = int.tryParse(creditsText);

    if (previousCgpa == null ||
        previousCgpa < 0 ||
        previousCgpa > 5) {
      return 'Previous CGPA must be between 0 and 5.';
    }

    if (previousCredits == null || previousCredits <= 0) {
      return 'Previous credit units must be a positive whole number.';
    }

    return null;
  }

  double get cumulativeCgpa {
    final previousCgpa =
        double.tryParse(previousCgpaController.text.trim()) ?? 0;

    final previousCredits =
        int.tryParse(previousCreditsController.text.trim()) ?? 0;

    final combinedCredits = previousCredits + totalCreditUnits;

    if (combinedCredits == 0) return 0;

    final previousWeightedPoints =
        previousCgpa * previousCredits;

    return (previousWeightedPoints + totalWeightedPoints) /
        combinedCredits;
  }

  void addCourse() {
    if (!_formKey.currentState!.validate()) return;

    final code = courseController.text.trim().toUpperCase();

    final alreadyExists = courses.any(
      (course) => course.code.toLowerCase() == code.toLowerCase(),
    );

    if (alreadyExists) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$code has already been added.'),
          backgroundColor: Colors.orange.shade800,
        ),
      );
      return;
    }

    final course = Course(
      code: code,
      creditUnit: int.parse(creditController.text.trim()),
      grade: selectedGrade,
    );

    setState(() {
      courses.add(course);
      courseController.clear();
      creditController.clear();
      selectedGrade = 'A';
    });

    FocusScope.of(context).unfocus();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$code added successfully.'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void removeCourse(int index) {
    final removedCourse = courses[index];

    setState(() {
      courses.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${removedCourse.code} removed.'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> clearAllCourses() async {
    if (courses.isEmpty) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Clear all courses?'),
          content: const Text(
            'This will remove every course currently entered. '
            'This action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Clear all'),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      setState(() {
        courses.clear();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('All courses cleared.')),
      );
    }
  }

  Widget buildGpaSummary() {
    final previousError = previousDataError;

    final hasCurrentCourses = courses.isNotEmpty;
    final hasValidPreviousData =
        hasPreviousData && previousError == null;

    return Card(
      color: Colors.blue.shade50,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Academic Summary',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            if (hasCurrentCourses) ...[
              const Text(
                'Semester GPA',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                semesterGpa.toStringAsFixed(2),
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Based on the courses entered in this semester.',
                style: TextStyle(color: Colors.grey.shade700),
              ),
              const SizedBox(height: 16),
              const Divider(),
            ],

            if (hasPreviousData && previousError != null) ...[
              Text(
                previousError,
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12),
            ],

            if (hasPreviousData && previousError == null ||
                hasCurrentCourses && !hasPreviousData) ...[
              const Text(
                'Cumulative CGPA',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                cumulativeCgpa.toStringAsFixed(2),
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                hasValidPreviousData
                    ? 'Includes your previous academic record.'
                    : 'Currently based on this semester only.',
                style: TextStyle(color: Colors.grey.shade700),
              ),
              const SizedBox(height: 16),
            ],

            Wrap(
              spacing: 20,
              runSpacing: 12,
              children: [
                _SummaryItem(
                  label: 'Courses',
                  value: courses.length.toString(),
                ),
                _SummaryItem(
                  label: 'Current Credits',
                  value: totalCreditUnits.toString(),
                ),
                _SummaryItem(
                  label: 'Grade Points',
                  value: totalWeightedPoints.toStringAsFixed(1),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Calculate your GPA',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Add your courses and grades to calculate your results.',
            style: TextStyle(color: Colors.grey.shade600),
          ),

          const SizedBox(height: 24),

          // COURSE INPUT FORM
          Card(
            elevation: 0,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Add a course',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      controller: courseController,
                      textCapitalization: TextCapitalization.characters,
                      decoration: const InputDecoration(
                        labelText: 'Course code',
                        hintText: 'e.g. SEN301',
                        prefixIcon: Icon(Icons.book),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter a course code.';
                        }

                        if (value.trim().length < 3) {
                          return 'Course code is too short.';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 14),

                    TextFormField(
                      controller: creditController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Credit units',
                        hintText: 'e.g. 3',
                        prefixIcon: Icon(Icons.numbers),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter credit units.';
                        }

                        final credits = int.tryParse(value.trim());

                        if (credits == null) {
                          return 'Enter a valid whole number.';
                        }

                        if (credits <= 0) {
                          return 'Credit units must be greater than zero.';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 14),

                    DropdownButtonFormField<String>(
                      value: selectedGrade,
                      decoration: const InputDecoration(
                        labelText: 'Grade',
                        prefixIcon: Icon(Icons.grade),
                      ),
                      items: grades.map((grade) {
                        return DropdownMenuItem(
                          value: grade,
                          child: Text(grade),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value == null) return;
                        setState(() {
                          selectedGrade = value;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: addCourse,
                        icon: const Icon(Icons.add),
                        label: const Text('Add Course'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // PREVIOUS ACADEMIC RECORD
          const Text(
            'Previous academic record (optional)',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Enter your previous CGPA and completed credit units '
            'to calculate your cumulative CGPA.',
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: previousCgpaController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Previous CGPA',
                    hintText: 'e.g. 4.20',
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: previousCreditsController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Previous credits',
                    hintText: 'e.g. 40',
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // COURSE LIST HEADER
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Your Courses',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (courses.isNotEmpty)
                TextButton.icon(
                  onPressed: clearAllCourses,
                  icon: const Icon(Icons.delete_outline, size: 18),
                  label: const Text('Clear all'),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.red,
                  ),
                ),
            ],
          ),

          const SizedBox(height: 8),

          if (courses.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.menu_book_outlined,
                    size: 42,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'No courses added yet',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Your courses will appear here.',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ],
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: courses.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final course = courses[index];

                return Card(
                  elevation: 0,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.shade50,
                      child: Text(
                        course.grade,
                        style: TextStyle(
                          color: Colors.blue.shade800,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(
                      course.code,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      '${course.creditUnit} credit units'
                      ' • ${course.gradePoint.toStringAsFixed(1)} grade points'
                      ' • ${course.weightedPoint.toStringAsFixed(1)} weighted points',
                    ),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.red,
                      ),
                      tooltip: 'Remove course',
                      onPressed: () => removeCourse(index),
                    ),
                  ),
                );
              },
            ),

          const SizedBox(height: 20),

          // GPA SUMMARY
          if (courses.isNotEmpty || hasPreviousData)
            buildGpaSummary(),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// SUMMARY WIDGET
// --------------------------------------------------

class _SummaryItem extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryItem({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade700,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
