
import 'package:classwork3/model/circle_model.dart';
import 'package:classwork3/widgets/my_button_widget.dart';
import 'package:classwork3/widgets/my_textformfield_widget.dart';
import 'package:classwork3/widgets/my_result_widget.dart';
import 'package:flutter/widgets.dart';

class AreaofcirclePage extends StatefulWidget {
  const AreaofcirclePage({super.key});

  @override
  State<AreaofcirclePage> createState() => _AreaofcirclePageState();
}

class _AreaofcirclePageState extends State<AreaofcirclePage> {

  // Controller
  final TextEditingController radiusController =
      TextEditingController();

  // Result variable
  String? result;

  // Gap
  final _gap = const SizedBox(height: 8);

  // Form key
  final _globalKey = GlobalKey<FormState>();

  // Calculate area
  void calculateArea() {

    if (!_globalKey.currentState!.validate()) return;

    final radius = double.parse(radiusController.text.trim());

    final CircleModel circleModel = CircleModel(
      radius: radius,
    );

    final area = circleModel.calculateArea();

    setState(() {
      result = area.toStringAsFixed(2);
    });
  }

  // Dispose controller
  @override
  void dispose() {
    radiusController.dispose();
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

              // Radius input
              MyTextFormFieldWidget(
                controller: radiusController,
                labelText: "Enter radius",
                errorText: "Please enter radius",
              ),

              _gap,

              // Calculate button
              MyButtonWidgets(
                text: "Calculate Area",
                onPressed: calculateArea,
              ),

              _gap,

              // Display result
              MyResultWidget(
                result: result ?? "",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
