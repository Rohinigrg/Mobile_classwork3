
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class MyTextFormFieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String errorText;

  const MyTextFormFieldWidget({
    super.key,
    required this.controller,
    required this.labelText,
    required this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: labelText,
        border: const OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return errorText;
        }
        if (double.tryParse(value) == null) {
          return "Please enter a valid number";
        }
        return null;
      },
    );
  }
}
