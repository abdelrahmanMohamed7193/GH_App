import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

 class Toast
{

  static void showSuccessToast({
    required String msg,
    required BuildContext context,
  }) =>
      CherryToast.success(
        width: MediaQuery.of(context).size.width*0.8,
        title:  Text(msg, style: TextStyle(color: AppColors.textPrimary)),
      ).show(context);


  static void showErrorToast({
    required String msg,
    required BuildContext context,
  }) =>
      CherryToast.error(
        width: MediaQuery.of(context).size.width*0.8,
        title:  Text(msg, style:   TextStyle(color: AppColors.textPrimary)),
      ).show(context);
}
