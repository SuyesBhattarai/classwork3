

import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final TextEditingController principalController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController rateController = TextEditingController();

  double result = 0;

  final _gap = const SizedBox(height: 8);
  final _globalKey = GlobalKey<FormState>();

  String? _validateNonNegativeNumber(String? value, String emptyMessage) {
    if (value == null || value.trim().isEmpty) {
      return emptyMessage;
    }
    final parsed = double.tryParse(value.trim());
    if (parsed == null || !parsed.isFinite) {
      return 'Please enter a valid number';
    }
    if (parsed < 0) {
      return 'Value cannot be negative';
    }
    return null;
  }

  @override
  void dispose() {
    principalController.dispose();
    timeController.dispose();
    rateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: ColoredBox(
        color: Colors.yellow, // equivalent to Colors.amber[100]
        child: Form(
          key: _globalKey,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TextFormField(
                    controller: principalController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Enter Principal Amount',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => _validateNonNegativeNumber(
                      value,
                      'Please enter principal amount',
                    ),
                  ),
                  _gap,
                  TextFormField(
                    controller: timeController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Enter Time (Years)',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => _validateNonNegativeNumber(
                      value,
                      'Please enter time',
                    ),
                  ),
                  _gap,
                  TextFormField(
                    controller: rateController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Enter Rate (%)',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => _validateNonNegativeNumber(
                      value,
                      'Please enter rate',
                    ),
                  ),
                  _gap,
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_globalKey.currentState!.validate()) {
                          final principal = double.parse(
                            principalController.text.trim(),
                          );
                          final time = double.parse(
                            timeController.text.trim(),
                          );
                          final rate = double.parse(
                            rateController.text.trim(),
                          );

                          setState(() {
                            result = (principal * time * rate) / 100;
                          });
                        }
                      },
                      child: const Text('Calculate Interest'),
                    ),
                  ),
                  _gap,
                  Text(
                    'Simple Interest: ${result.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}