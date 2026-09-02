import 'package:flutter/material.dart';

class ForgetPasswordHeader extends StatelessWidget {
  const ForgetPasswordHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          padding: EdgeInsets.zero,
          alignment: Alignment.centerLeft,
        ),

        const SizedBox(height: 30),

        const Text(
          'نسيت كلمة المرور؟',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        const Text(
          'أدخل البريد الإلكتروني المرتبط بحسابك، '
              'وسنرسل لك رابطًا لإعادة تعيين كلمة المرور.',
          style: TextStyle(
            fontSize: 15,
            height: 1.6,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}