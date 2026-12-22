

import 'package:flutter/widgets.dart';

class MyResultWidget extends StatelessWidget {
  final String result;

  const MyResultWidget({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      result,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
