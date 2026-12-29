import 'package:flutter/material.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/section_heading.dart';
import '../domain/unit_converter.dart';

class ConverterTab extends StatefulWidget {
  const ConverterTab({super.key});

  @override
  State<ConverterTab> createState() => _ConverterTabState();
}

class _ConverterTabState extends State<ConverterTab> {
  final _formKey = GlobalKey<FormState>();
  final _valueController = TextEditingController();

  UnitCategory _category = UnitCategory.temperature;
  String _from = 'Celsius';
  String _to = 'Fahrenheit';
  double? _result;

  List<String> get _availableUnits => UnitConverter.units[_category]!;

  @override
  void dispose() {
    _valueController.dispose();
    super.dispose();
  }

  void _changeCategory(UnitCategory? category) {
    if (category == null) return;
    setState(() {
      _category = category;
      _from = UnitConverter.units[category]![0];
      _to = UnitConverter.units[category]![1];
      _result = null;
    });
  }

  void _swapUnits() {
    setState(() {
      final previousFrom = _from;
      _from = _to;
      _to = previousFrom;
      _result = null;
    });
  }

  void _convert() {
    if (!_formKey.currentState!.validate()) return;
    final value = double.parse(_valueController.text.trim());

    setState(() {
      _result = UnitConverter.convert(
        value: value,
        category: _category,
        from: _from,
        to: _to,
      );
    });
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            title: 'Unit converter',
            subtitle: 'Quickly convert measurements between common units.',
          ),
          const SizedBox(height: 22),
          AppCard(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _FieldLabel('Measurement'),
                  const SizedBox(height: 9),
                  SegmentedButton<UnitCategory>(
                    segments: const [
                      ButtonSegment(
                        value: UnitCategory.temperature,
                        label: Text('Temp'),
                        icon: Icon(Icons.thermostat_rounded),
                      ),
                      ButtonSegment(
                        value: UnitCategory.length,
                        label: Text('Length'),
                        icon: Icon(Icons.straighten_rounded),
                      ),
                      ButtonSegment(
                        value: UnitCategory.weight,
                        label: Text('Weight'),
                        icon: Icon(Icons.monitor_weight_outlined),
                      ),
                    ],
                    selected: {_category},
                    onSelectionChanged: (selection) =>
                        _changeCategory(selection.first),
                    showSelectedIcon: false,
                  ),
                  const SizedBox(height: 22),
                  const _FieldLabel('Value'),
                  const SizedBox(height: 9),
                  TextFormField(
                    controller: _valueController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                    decoration: const InputDecoration(
                      hintText: 'Enter a value',
                      prefixIcon: Icon(Icons.edit_outlined),
                    ),
                    validator: (value) {
                      final parsed = double.tryParse(value?.trim() ?? '');
                      if (parsed == null || !parsed.isFinite) {
                        return 'Enter a valid number.';
                      }
                      if (_category != UnitCategory.temperature &&
                          parsed < 0) {
                        return 'This measurement cannot be negative.';
                      }
                      return null;
                    },
                    onChanged: (_) {
                      if (_result != null) setState(() => _result = null);
                    },
                  ),
                  const SizedBox(height: 22),
                  const _FieldLabel('Convert units'),
                  const SizedBox(height: 9),
                  Row(
                    children: [
                      Expanded(
                        child: _UnitDropdown(
                          value: _from,
                          units: _availableUnits,
                          onChanged: (value) => setState(() {
                            _from = value!;
                            _result = null;
                          }),
                        ),
                      ),
                      IconButton.filledTonal(
                        onPressed: _swapUnits,
                        tooltip: 'Swap units',
                        icon: const Icon(Icons.swap_horiz_rounded),
                      ),
                      Expanded(
                        child: _UnitDropdown(
                          value: _to,
                          units: _availableUnits,
                          onChanged: (value) => setState(() {
                            _to = value!;
                            _result = null;
                          }),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: _convert,
                    icon: const Icon(Icons.calculate_outlined),
                    label: const Text('Convert measurement'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            switchInCurve: Curves.easeOutBack,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, .12),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            ),
            child: _result == null
                ? const SizedBox.shrink(key: ValueKey('empty'))
                : _ResultCard(
                    key: ValueKey('result-$_result-$_from-$_to'),
                    result: _result!,
                    unit: _to,
                  ),
          ),
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.label);
  final String label;

  @override
  Widget build(BuildContext context) => Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.w700),
      );
}

class _UnitDropdown extends StatelessWidget {
  const _UnitDropdown({
    required this.value,
    required this.units,
    required this.onChanged,
  });

  final String value;
  final List<String> units;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      isExpanded: true,
      decoration: const InputDecoration(contentPadding: EdgeInsets.symmetric(
        horizontal: 12, vertical: 14,
      )),
      items: units
          .map((unit) => DropdownMenuItem(value: unit, child: Text(
                unit,
                overflow: TextOverflow.ellipsis,
              )))
          .toList(),
      onChanged: onChanged,
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({
    required this.result,
    required this.unit,
    super.key,
  });

  final double result;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Color(0xFFE8EDFF),
            child: Icon(Icons.check_rounded, color: Color(0xFF3659D9)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Your result',
                  style: TextStyle(color: Color(0xFF778198)),
                ),
                const SizedBox(height: 4),
                Text(
                  '${result.toStringAsFixed(2)} $unit',
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
