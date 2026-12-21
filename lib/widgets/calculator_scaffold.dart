import 'package:material_ui/material_ui.dart';

class CalculatorScaffold extends StatelessWidget {
  const CalculatorScaffold({
    super.key,
    required this.title,
    required this.fields,
    required this.onCalculate,
    required this.result,
    this.onBack,
  });

  final String title;
  final List<Widget> fields;
  final VoidCallback onCalculate;
  final String? result;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: onBack == null
            ? null
            : IconButton(
                tooltip: 'Back to dashboard',
                onPressed: onBack,
                icon: const Icon(Icons.arrow_back),
              ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 15),
          for (var index = 0; index < fields.length; index++) ...[
            fields[index],
            if (index < fields.length - 1) const SizedBox(height: 16),
          ],
          const SizedBox(height: 20),
          FilledButton(onPressed: onCalculate, child: const Text('Calculate')),
          if (result != null) ...[
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  result!,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

Widget numberField(TextEditingController controller, String label) {
  return TextField(
    controller: controller,
    keyboardType: const TextInputType.numberWithOptions(decimal: true),
    decoration: InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
    ),
  );
}

String formatCalculationNumber(double value) => value.toStringAsFixed(2);
