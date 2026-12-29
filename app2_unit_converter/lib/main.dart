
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

// UNIT CONVERTER SCREEN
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
    // TEMPERATURE CONVERSION
    if (selectedCategory == 'Temperature') {
      if (fromUnit == toUnit) return value;

      if (fromUnit == 'Celsius' &&
          toUnit == 'Fahrenheit') {
        return (value * 9 / 5) + 32;
      }

      return (value - 32) * 5 / 9;
    }

    // LENGTH CONVERSION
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

    // WEIGHT CONVERSION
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

          // CATEGORY SELECTION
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

          // INPUT FIELD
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

          // UNIT SELECTION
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

          // CONVERT BUTTON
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

          // RESULT DISPLAY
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

// CGPA CALCULATOR SCREEN
class CgpaCalculatorTab extends StatelessWidget {
  const CgpaCalculatorTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.school,
            size: 60,
            color: Colors.blue,
          ),
          SizedBox(height: 16),
          Text(
            'CGPA Calculator',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text('Calculate your GPA with ease.'),
        ],
      ),
    );
  }
}
