import 'package:classwork3/model/simple_interest_model.dart';
import 'package:classwork3/widgets/my_button_widget.dart';
import 'package:classwork3/widgets/my_textformfield_widget.dart';
import 'package:classwork3/widgets/my_result_widget.dart';
import 'package:flutter/widgets.dart';

class SimpleinterestPage extends StatelessWidget {
  const SimpleinterestPage({super.key});

  @override
  Widget build(BuildContext context) {
    final principalController = TextEditingController();
    final rateController = TextEditingController();
    final timeController = TextEditingController();

    final globalKey = GlobalKey<FormState>();

    String? result;

    return SizedBox(
      width: double.infinity,
      child: StatefulBuilder(
        builder: (context, setState) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: globalKey,
              child: Column(
                children: [
                  MyTextFormFieldWidget(
                    controller: principalController,
                    labelText: 'Principal Amount',
                    errorText: 'Enter principal amount',
                  ),

                  const SizedBox(height: 10),

                  MyTextFormFieldWidget(
                    controller: rateController,
                    labelText: 'Rate',
                    errorText: 'Enter rate',
                  ),

                  const SizedBox(height: 10),

                  MyTextFormFieldWidget(
                    controller: timeController,
                    labelText: 'Time',
                    errorText: 'Enter time',
                  ),

                  const SizedBox(height: 15),

                  MyButtonWidgets(
                    text: 'Calculate SI',
                    onPressed: () {
                      if (globalKey.currentState!.validate()) {
                        final model = SimpleInterestModel(
                          principal: double.parse(
                            principalController.text,
                          ),
                          rate: double.parse(rateController.text),
                          time: double.parse(timeController.text),
                        );

                        setState(() {
                          result = model
                              .calculateInterest()
                              .toStringAsFixed(2);
                        });
                      }
                    },
                  ),

                  const SizedBox(height: 15),

                  if (result != null)
                    MyResultWidget(
                      result: 'Simple Interest: $result',
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
