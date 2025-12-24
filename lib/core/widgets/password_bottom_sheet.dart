import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../generated/l10n.dart';
import '../helpers/spacing.dart';
import '../theme/app_text_styles.dart';
import 'custom_button.dart';
import 'custom_text_feild.dart';

class PasswordBottomSheet {
  static Future<void> show({
    required BuildContext context,

    final String? Function(String?)? validator,
    required void Function({
      String? newPassword,
      String? current,
      String? confirmPassword,
    })
    onChanged,
  }) {
    final controllerFirst = TextEditingController();
    final controllerSecond = TextEditingController();
    final controllerThird = TextEditingController();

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
                  Text(s.changePassword, style: AppTextStyles.font16BlackBold),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => context.pop(),
                  ),
                ],
              ),
              Text(
                s.updatePasswordDesc,
                style: AppTextStyles.font14grayRegular,
              ),
              vGap(20.h),

              Text(s.currentPassword, style: AppTextStyles.font16BlackRegular),
              vGap(5),
              CustomTextFormField(
                controller: controllerFirst,
                hintText: '',
                textInputType: TextInputType.visiblePassword,
                validator: validator,
              ),
              vGap(20.h),

              // لو في Confirm Password
              Text(s.newPassword, style: AppTextStyles.font16BlackRegular),
              vGap(5),
              CustomTextFormField(
                controller: controllerSecond,
                hintText: '',
                textInputType: TextInputType.visiblePassword,
                validator: validator,
              ),
              vGap(20.h),

              Text(s.confirmPassword, style: AppTextStyles.font16BlackRegular),
              vGap(5),
              CustomTextFormField(
                controller: controllerThird,
                hintText: '',
                textInputType: TextInputType.visiblePassword,
                validator: validator,
              ),
              vGap(20.h),

              CustomButton(
                text: S.of(context).save,
                onPressed: () {
                  onChanged(
                    current: controllerFirst.text.isNotEmpty
                        ? controllerFirst.text
                        : null,
                    newPassword: controllerSecond.text.isNotEmpty
                        ? controllerSecond.text
                        : null,
                    confirmPassword: controllerThird.text.isNotEmpty
                        ? controllerThird.text
                        : null,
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
