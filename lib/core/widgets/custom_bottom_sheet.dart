import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../generated/l10n.dart';
import '../helpers/spacing.dart';
import '../theme/app_text_styles.dart';
import 'custom_button.dart';
import 'custom_text_feild.dart';

class CustomBottomSheet {
  static Future<void> show({
    required BuildContext context,

    required String name,
    required String email,
    final String? Function(String?)? validator,
    required void Function({
    String? newName,
    String? newEmail,
    }) onChanged,
  }) {
    final controllerFirst = TextEditingController(text: name);
    final controllerSecond = TextEditingController(text: email);

    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final s = S.of(context);

        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 25,
            top: 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(s.editProfile, style: AppTextStyles.font16BlackBold),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => context.pop(),
                  ),
                ],
              ),
              Text(s.updateInfo, style: AppTextStyles.font14grayRegular),
              vGap(20.h),
              Text(s.fullNameEn, style: AppTextStyles.font16BlackRegular),
              vGap(5),
              CustomTextFormField(
                controller: controllerFirst,
                hintText: '',
                textInputType: TextInputType.text,
                validator: validator,
              ),
              vGap(20.h),
              Text(s.email, style: AppTextStyles.font16BlackRegular),
              vGap(5),
              CustomTextFormField(
                controller: controllerSecond,
                hintText: '',
                textInputType: TextInputType.text,
                validator: validator,
              ),
              vGap(20.h),

              CustomButton(
                text: S.of(context).save,
                onPressed: () {
                  onChanged(
                    newName: controllerFirst.text,
                    newEmail: controllerSecond.text,
                  );
                  context.pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

