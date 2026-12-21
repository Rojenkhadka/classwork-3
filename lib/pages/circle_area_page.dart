import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../widgets/calculator_scaffold.dart';

class CircleAreaPage extends StatefulWidget {
  const CircleAreaPage({super.key, this.onBack});

  final VoidCallback? onBack;

  @override
  State<CircleAreaPage> createState() => _CircleAreaPageState();
}

class _CircleAreaPageState extends State<CircleAreaPage> {
  final _radiusController = TextEditingController();
  String? _result;

  @override
  void dispose() {
    _radiusController.dispose();
    super.dispose();
  }

  void _calculate() {
    final radius = double.tryParse(_radiusController.text.trim());
    setState(() {
      _result = radius == null || radius < 0
          ? 'Enter a valid non-negative radius.'
          : 'Area: ${formatCalculationNumber(math.pi * radius * radius)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return CalculatorScaffold(
      title: 'Area of a circle',
      fields: [numberField(_radiusController, 'Radius')],
      onCalculate: _calculate,
      result: _result,
      onBack: widget.onBack,
    );
  }
}
