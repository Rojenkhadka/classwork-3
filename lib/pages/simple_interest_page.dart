import 'package:material_ui/material_ui.dart';

import '../widgets/calculator_scaffold.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key, this.onBack});

  final VoidCallback? onBack;

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final _principalController = TextEditingController();
  final _rateController = TextEditingController();
  final _timeController = TextEditingController();
  String? _result;

  @override
  void dispose() {
    _principalController.dispose();
    _rateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  void _calculate() {
    final principal = double.tryParse(_principalController.text.trim());
    final rate = double.tryParse(_rateController.text.trim());
    final time = double.tryParse(_timeController.text.trim());
    if (principal == null || rate == null || time == null) {
      setState(() => _result = 'Enter valid numbers in all fields.');
      return;
    }
    final interest = principal * rate * time / 100;
    setState(
      () => _result = 'Simple interest: ${formatCalculationNumber(interest)}',
    );
  }

  @override
  Widget build(BuildContext context) {
    return CalculatorScaffold(
      title: 'Simple interest',
      fields: [
        numberField(_principalController, 'Principal'),
        numberField(_rateController, 'Annual rate (%)'),
        numberField(_timeController, 'Time (years)'),
      ],
      onCalculate: _calculate,
      result: _result,
      onBack: widget.onBack,
    );
  }
}
