import 'package:flutter/material.dart';
import 'package:flutter_test_/core/constants.dart';

class Otp_Container_Widget extends StatefulWidget {
  const Otp_Container_Widget({super.key});

  @override
  State<Otp_Container_Widget> createState() => _Otp_Container_WidgetState();
}

class _Otp_Container_WidgetState extends State<Otp_Container_Widget> {
  final List<TextEditingController> _controllers =
      List.generate(6, (index) => TextEditingController());

  String getOtp() => _controllers.map((c) => c.text).join();

  @override
  void dispose() {
    for (var c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 6,
        separatorBuilder: (context, index) => kwidth,
        itemBuilder: (context, index) {
          return SizedBox(
            width: 50,
            child: TextField(
              controller: _controllers[index],
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              maxLength: 1,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                counterText: '',
              ),
              onChanged: (value) {
                if (value.isNotEmpty && index < 5) {
                  FocusScope.of(context).nextFocus();
                } else if (value.isEmpty && index > 0) {
                  FocusScope.of(context).previousFocus();
                }
              },
            ),
          );
        },
      ),
    );
  }
}
