import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/widgets/custom_outlined_button.dart';
import '../../../../../generated/l10n.dart';



class PreviewTabView extends StatelessWidget {
  const PreviewTabView({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.grey.shade100,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.description_outlined, color: Colors.grey, size: 100.sp),
          vGap(15),
          Text(
            s.sample_preview,
            style: AppTextStyles.font14grayRegular.copyWith(fontSize: 20.sp),
          ),
          vGap(15),
          Text(
            s.read_first_chapter,
            style: AppTextStyles.font14grayRegular.copyWith(fontSize: 20.sp),
            textAlign: TextAlign.center,
          ),
          vGap(15),
          CustomOutlinedButton(onPressed: () {  }, text: s.read_sample, width: 150.sp,)
        ],
      ),
    );
  }
}
