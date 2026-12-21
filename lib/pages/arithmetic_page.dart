import 'package:material_ui/material_ui.dart';

import '../widgets/calculator_scaffold.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key, this.onBack});

  final VoidCallback? onBack;

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final _firstController = TextEditingController();
  final _secondController = TextEditingController();
  String _operation = '+';
  String? _result;

  @override
  void dispose() {
    _firstController.dispose();
    _secondController.dispose();
    super.dispose();
  }

  void _calculate() {
    final first = double.tryParse(_firstController.text.trim());
    final second = double.tryParse(_secondController.text.trim());
    if (first == null || second == null) {
      setState(() => _result = 'Enter valid numbers in both fields.');
      return;
    }
    if (_operation == '÷' && second == 0) {
      setState(() => _result = 'Cannot divide by zero.');
      return;
    }

    final value = switch (_operation) {
      '+' => first + second,
      '−' => first - second,
      '×' => first * second,
      '÷' => first / second,
      _ => throw StateError('Unknown arithmetic operation: $_operation'),
    };
    setState(() => _result = 'Result: ${formatCalculationNumber(value)}');
  }

  @override
  Widget build(BuildContext context) {
    return CalculatorScaffold(
      title: 'Arithmetic operations',
      fields: [
        numberField(_firstController, 'First number'),
        DropdownButtonFormField<String>(
          initialValue: _operation,
          decoration: const InputDecoration(
            labelText: 'Operation',
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(value: '+', child: Text('Add (+)')),
            DropdownMenuItem(value: '−', child: Text('Subtract (−)')),
            DropdownMenuItem(value: '×', child: Text('Multiply (×)')),
            DropdownMenuItem(value: '÷', child: Text('Divide (÷)')),
          ],
          onChanged: (value) {
            if (value != null) setState(() => _operation = value);
          },
        ),
        numberField(_secondController, 'Second number'),
      ],
      onCalculate: _calculate,
      result: _result,
      onBack: widget.onBack,
    );
  }
}
