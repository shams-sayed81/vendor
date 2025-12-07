import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';

class AppDecorations {
  AppDecorations._(); // private constructor to prevent instantiation

  static BoxDecoration get containerDecoration => BoxDecoration(
    color: AppColors.white,
    borderRadius: BorderRadius.circular(12.r),


  );
}