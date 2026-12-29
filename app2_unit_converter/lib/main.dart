
import 'package:flutter/material.dart';

void main() {
  runApp(const SmartCalculatorApp());
}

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
      ),
      home: const CalculatorHomePage(),
    );
  }
}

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
        title: const Text('Smart Student Calculator'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: pages[selectedIndex],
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
            label: 'Unit Converter',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: 'CGPA Calculator',
          ),
        ],
      ),
    );
  }
}

// ==========================================
// UNIT CONVERTER
// ==========================================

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

  void changeCategory(String category) {
    setState(() {
      selectedCategory = category;
      fromUnit = units[category]![0];
      toUnit = units[category]![1];
      result = '';
    });
  }

  double convert(double value) {
    // TEMPERATURE
    if (selectedCategory == 'Temperature') {
      if (fromUnit == toUnit) return value;

      if (fromUnit == 'Celsius') {
        return (value * 9 / 5) + 32;
      }

      return (value - 32) * 5 / 9;
    }

    // LENGTH
    if (selectedCategory == 'Length') {
      double metres;

      if (fromUnit == 'Metres') {
        metres = value;
      } else if (fromUnit == 'Centimetres') {
        metres = value / 100;
      } else {
        metres = value / 3.28084;
      }

      if (toUnit == 'Metres') return metres;
      if (toUnit == 'Centimetres') return metres * 100;

      return metres * 3.28084;
    }

    // WEIGHT
    if (fromUnit == toUnit) return value;

    if (fromUnit == 'Kilograms') {
      return value * 2.20462;
    }

    return value / 2.20462;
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
        result = 'Negative values are not allowed.';
      });
      return;
    }

    final convertedValue = convert(input);

    setState(() {
      result =
          '${input.toStringAsFixed(2)} $fromUnit = '
          '${convertedValue.toStringAsFixed(2)} $toUnit';
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Unit Converter',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Convert between different measurement units.',
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 24),

          const Text(
            'Conversion Category',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          DropdownButtonFormField<String>(
            value: selectedCategory,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.category),
            ),
            items: units.keys.map((category) {
              return DropdownMenuItem(
                value: category,
                child: Text(category),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                changeCategory(value);
              }
            },
          ),

          const SizedBox(height: 20),

          const Text(
            'Enter Value',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          TextField(
            controller: valueController,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
              signed: true,
            ),
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Enter a value',
              prefixIcon: Icon(Icons.numbers),
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Convert From',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          DropdownButtonFormField<String>(
            value: fromUnit,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
            ),
            items: units[selectedCategory]!.map((unit) {
              return DropdownMenuItem(
                value: unit,
                child: Text(unit),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  fromUnit = value;
                  result = '';
                });
              }
            },
          ),

          const SizedBox(height: 16),

          const Text(
            'Convert To',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          DropdownButtonFormField<String>(
            value: toUnit,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
            ),
            items: units[selectedCategory]!.map((unit) {
              return DropdownMenuItem(
                value: unit,
                child: Text(unit),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  toUnit = value;
                  result = '';
                });
              }
            },
          ),

          const SizedBox(height: 24),

          ElevatedButton.icon(
            onPressed: performConversion,
            icon: const Icon(Icons.calculate),
            label: const Text('Convert'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(16),
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
          ),

          const SizedBox(height: 20),

          if (result.isNotEmpty)
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  result,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ==========================================
// COURSE MODEL
// ==========================================

class Course {
  final String code;
  final int creditUnit;
  final String grade;

  const Course({
    required this.code,
    required this.creditUnit,
    required this.grade,
  });
}

// ==========================================
// CGPA CALCULATOR
// ==========================================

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

  String selectedGrade = 'A';

  final List<Course> courses = [];

  final List<String> grades = [
    'A', 'B', 'C', 'D', 'E', 'F'
  ];

  @override
  void dispose() {
    courseController.dispose();
    creditController.dispose();
    super.dispose();
  }

  // ADD COURSE
  void addCourse() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final newCourse = Course(
      code: courseController.text.trim().toUpperCase(),
      creditUnit: int.parse(creditController.text.trim()),
      grade: selectedGrade,
    );

    setState(() {
      courses.add(newCourse);

      courseController.clear();
      creditController.clear();

      selectedGrade = 'A';
    });

    FocusScope.of(context).unfocus();
  }

  // REMOVE COURSE
  void removeCourse(int index) {
    setState(() {
      courses.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'CGPA Calculator',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Add your courses and their grades.',
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 24),

          // COURSE INPUT FORM
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Course Code',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                TextFormField(
                  controller: courseController,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(
                    hintText: 'e.g. SEN301',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.book),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a course code.';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                const Text(
                  'Credit Unit',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                TextFormField(
                  controller: creditController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    hintText: 'e.g. 3',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.numbers),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter the credit unit.';
                    }

                    final unit = int.tryParse(value.trim());

                    if (unit == null) {
                      return 'Enter a valid whole number.';
                    }

                    if (unit <= 0) {
                      return 'Credit unit must be greater than zero.';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                const Text(
                  'Grade',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                DropdownButtonFormField<String>(
                  value: selectedGrade,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.grade),
                  ),
                  items: grades.map((grade) {
                    return DropdownMenuItem(
                      value: grade,
                      child: Text('Grade $grade'),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedGrade = value;
                      });
                    }
                  },
                ),

                const SizedBox(height: 20),

                ElevatedButton.icon(
                  onPressed: addCourse,
                  icon: const Icon(Icons.add),
                  label: const Text('Add Course'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          // COURSE LIST HEADING
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Added Courses',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                '${courses.length} courses',
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // COURSE LIST
          if (courses.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      Icons.menu_book,
                      size: 45,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'No courses added yet.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            )
          else
            ...courses.asMap().entries.map((entry) {
              final index = entry.key;
              final course = entry.value;

              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue.shade100,
                    child: Text(
                      course.grade,
                      style: const TextStyle(
                        color: Colors.blue,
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
                    '${course.creditUnit} Credit Unit(s)',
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
            }),
        ],
      ),
    );
  }
}
