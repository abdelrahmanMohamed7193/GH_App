class AppValidators {
  AppValidators._();

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'البريد الإلكتروني مطلوب';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'البريد الإلكتروني غير صالح';
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'كلمة المرور مطلوبة';
    }
    if (value.length < 8) {
      return 'كلمة المرور يجب أن تكون 8 أحرف على الأقل';
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'كلمة المرور يجب أن تحتوي على حرف كبير واحد على الأقل';
    }
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return 'كلمة المرور يجب أن تحتوي على حرف صغير واحد على الأقل';
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'كلمة المرور يجب أن تحتوي على رقم واحد على الأقل';
    }
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
      return 'كلمة المرور يجب أن تحتوي على رمز خاص واحد على الأقل';
    }
    return null;
  }

  static String? loginPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'كلمة المرور مطلوبة';
    }
    return null;
  }

  static String? required(String? value, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? 'هذا الحقل'} مطلوب';
    }
    return null;
  }

  static Map<String, dynamic> detectPhoneCountry(String? value) {
    if (value == null || value.trim().isEmpty) {
      return {'isValid': false, 'country': null, 'message': 'رقم الهاتف مطلوب'};
    }
    final clean = value.trim();

    // Egypt: 010, 011, 012, 015 followed by 8 digits (11 digits total starting with 0)
    final egyptRegex = RegExp(r'^01[0-2,5][0-9]{8}$');
    if (egyptRegex.hasMatch(clean)) {
      return {
        'isValid': true,
        'country': 'مصر (Egypt)',
        'message': 'صيغة مضبوطة لرقم مصري صحيح',
      };
    }

    // Saudi Arabia & UAE (05 followed by 8 digits, 10 digits total starting with 05)
    final saudiUaeRegex = RegExp(r'^05[0-9]{8}$');
    if (saudiUaeRegex.hasMatch(clean)) {
      // Differentiate Saudi vs UAE if prefix matches specific ranges or general Gulf
      // Saudi 050, 053, 054, 055, 056, 057, 058, 059
      // UAE 050, 052, 054, 055, 056, 058
      final prefix = clean.substring(0, 3);
      if (['050', '053', '054', '055', '056', '057', '058', '059'].contains(prefix)) {
        return {
          'isValid': true,
          'country': 'السعودية (Saudi Arabia)',
          'message': 'صيغة مضبوطة لرقم سعودي صحيح',
        };
      } else if (['050', '052', '054', '055', '056', '058'].contains(prefix)) {
        return {
          'isValid': true,
          'country': 'الإمارات (UAE)',
          'message': 'صيغة مضبوطة لرقم إماراتي صحيح',
        };
      } else {
        return {
          'isValid': true,
          'country': 'الخليج (GCC)',
          'message': 'صيغة مضبوطة لرقم خليجي صحيح',
        };
      }
    }

    return {
      'isValid': false,
      'country': null,
      'message': 'رقم الهاتف غير صالح (مصري 01X أو سعودي/إماراتي 05X)',
    };
  }

  static String? phone(String? value) {
    final res = detectPhoneCountry(value);
    if (res['isValid'] == true) {
      return null;
    }
    return res['message'] as String?;
  }

  static String? name(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'الاسم مطلوب';
    }
    if (value.trim().length < 3) {
      return 'الاسم يجب أن يكون 3 أحرف على الأقل';
    }
    return null;
  }

  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'تأكيد كلمة المرور مطلوب';
    }
    if (value != password) {
      return 'كلمتا المرور غير متطابقتين';
    }
    return null;
  }

  static String? age(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'العمر مطلوب';
    }
    final age = int.tryParse(value.trim());
    if (age == null) {
      return 'العمر يجب أن يكون رقماً';
    }
    if (age < 18 || age > 100) {
      return 'العمر يجب أن يكون بين 18 و 100';
    }
    return null;
  }

  static String? department(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'القسم مطلوب';
    }
    return null;
  }
}
