
import 'package:classwork3/model/arithmetic_model.dart';
import 'package:classwork3/widgets/my_button_widget.dart';
import 'package:classwork3/widgets/my_textformfield_widget.dart';
import 'package:flutter/widgets.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {

  // Controllers
  final TextEditingController firstController =
      TextEditingController();

  final TextEditingController secondController =
      TextEditingController();

  String? result;

  final _gap = const SizedBox(height: 8);

  // Form key
  final _globalKey = GlobalKey<FormState>();

  // Calculation
  void calculate(String operator) {

    if (!_globalKey.currentState!.validate()) return;

    final first = double.parse(firstController.text.trim());
    final second = double.parse(secondController.text.trim());

    final ArithmeticModel arithmeticModel = ArithmeticModel(
      first: first,
      second: second,
    );

    final answer = arithmeticModel.calculate(operator);

    setState(() {
      if (answer == null) {
        result = operator == '/'
            ? "Cannot divide by zero"
            : "Unknown operator";
      } else {
        result = "$answer";
      }
    });
  }

  // Dispose controllers
  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _globalKey,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: SingleChildScrollView(
          child: Column(
            children: [

              MyTextFormFieldWidget(
                controller: firstController,
                labelText: "Enter first number",
                errorText: "Please enter first number",
              ),

              _gap,

              MyTextFormFieldWidget(
                controller: secondController,
                labelText: "Enter second number",
                errorText: "Please enter second number",
              ),

              _gap,

              MyButtonWidgets(
                text: "Add",
                onPressed: () => calculate('+'),
              ),

              _gap,

              MyButtonWidgets(
                text: "Subtract",
                onPressed: () => calculate('-'),
              ),

              _gap,

              MyButtonWidgets(
                text: "Multiply",
                onPressed: () => calculate('*'),
              ),

              _gap,

              MyButtonWidgets(
                text: "Divide",
                onPressed: () => calculate('/'),
              ),

              _gap,

              Text(
                result ?? "",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
