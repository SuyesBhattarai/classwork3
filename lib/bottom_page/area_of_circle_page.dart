
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class AreaOfCirclePage extends StatefulWidget {
  const AreaOfCirclePage({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  final TextEditingController radiusController = TextEditingController();

  double result = 0;

  final _gap = const SizedBox(height: 8);

  final _globalKey = GlobalKey<FormState>();

  @override
  void dispose() {
    radiusController.dispose();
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
                    controller: radiusController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Enter radius",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter radius";
                      }

                      if (double.tryParse(value.trim()) == null) {
                        return "Please enter a valid number";
                      }

                      if (double.parse(value.trim()) < 0) {
                        return "Radius cannot be negative";
                      }

                      return null;
                    },
                  ),
                  _gap,
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_globalKey.currentState!.validate()) {
                          final radius = double.parse(
                            radiusController.text.trim(),
                          );

                          setState(() {
                            result = 3.14159 * radius * radius;
                          });
                        }
                      },
                      child: const Text("Calculate Area"),
                    ),
                  ),
                  _gap,
                  Text(
                    "Result: ${result.toStringAsFixed(2)}",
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