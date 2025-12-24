import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../generated/l10n.dart';


class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Container(
      padding: EdgeInsets.only(top: 50, left: 16, right: 16, bottom: 20),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [AppColors.emerald, AppColors.teal]),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.appName, style: AppTextStyles.font25WhiteRegular),
                  vGap(10),
                  Text(s.tagline, style: AppTextStyles.font16WhiteRegular),
                ],
              ),

              CircleAvatar(
                radius: 30,
                backgroundColor: AppColors.grey.withValues(alpha: 0.4),
                child: Icon(
                  Icons.notifications_none_outlined,
                  color: AppColors.white,
                  size: 30.sp,
                ),
              ),
            ],
          ),

          vGap(20),
          SizedBox(
            height: 50,
            child: TextFormField(
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: AppColors.grey, size: 30),
                hintText: s.searchHint,
                hintStyle: AppTextStyles.font14grayRegular,
                fillColor: AppColors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
