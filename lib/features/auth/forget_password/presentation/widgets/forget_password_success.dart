import 'package:flutter/material.dart';

class ForgetPasswordSuccess extends StatelessWidget {
  const ForgetPasswordSuccess({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green.withValues(alpha: .1),
              ),
              child: const Icon(
                Icons.mark_email_read_outlined,
                size: 48,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'تم إرسال رابط الاستعادة',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'تم إرسال رابط لإعادة تعيين كلمة المرور '
                  'إلى بريدك الإلكتروني.\n'
                  'يرجى التحقق من البريد الوارد أو مجلد الرسائل غير المرغوب فيها.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                height: 1.6,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  'العودة لتسجيل الدخول',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}