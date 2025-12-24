import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/widgets/custom_outlined_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../generated/l10n.dart';
import '../helpers/spacing.dart';
import '../theme/app_text_styles.dart';
import 'custom_button.dart';
import 'custom_text_feild.dart';

class EditUserSheet {
  static Future<void> show({
    required BuildContext context,
    required String name,
    required String email,
    required String phone,
    final String? Function(String?)? validator,
    required void Function({
    String? newName,
    String? newEmail,
    String? newPhone,
    }) onChanged,
  }) {
    final controllerName = TextEditingController(text: name);
    final controllerEmail = TextEditingController(text: email);
    final controllerPhone = TextEditingController(text: phone);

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
                controller: controllerName,
                hintText: '',
                textInputType: TextInputType.text,
                validator: validator,
              ),
              vGap(20.h),

              Text(s.email, style: AppTextStyles.font16BlackRegular),
              vGap(5),
              CustomTextFormField(
                controller: controllerEmail,
                hintText: '',
                textInputType: TextInputType.emailAddress,
                validator: validator,
              ),
              vGap(20.h),

              Text('Phone', style: AppTextStyles.font16BlackRegular),
              vGap(5),
              CustomTextFormField(
                controller: controllerPhone,
                hintText: '',
                textInputType: TextInputType.phone,
                validator: validator,
              ),
              vGap(20.h),

              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      color: AppColors.purple,
                      text: S.of(context).save,
                      onPressed: () {
                        onChanged(
                          newName: controllerName.text,
                          newEmail: controllerEmail.text,
                          newPhone: controllerPhone.text,
                        );
                        context.pop();
                      },
                    ),
                  ),
                  hGap(10),
                  Expanded(child: CustomOutlinedButton(onPressed: () => context.pop(), text: s.cancel))
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
