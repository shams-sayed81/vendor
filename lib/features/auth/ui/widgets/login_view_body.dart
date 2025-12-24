import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:ebook/core/widgets/custom_button.dart';
import 'package:ebook/core/widgets/custom_text_feild.dart';
import 'package:ebook/features/auth/logic/auth_cubit.dart';
import 'package:ebook/features/auth/ui/views/sign_up_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../generated/l10n.dart';

class LoginViewBody extends StatelessWidget {
  const LoginViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final cubit = context.read<AuthCubit>();

    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
        child: Container(
          width: 500.w, // Max width for larger screens, responsive on mobile
          padding: EdgeInsets.all(32.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha((0.05 * 255).toInt()),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Form(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.login,
                  style: AppTextStyles.font16BlackBold.copyWith(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                vGap(8),
                Text(
                  s.enterEmailPassword,
                  style: AppTextStyles.font14grayRegular.copyWith(
                    fontSize: 16.sp,
                    color: Colors.blueGrey[400],
                  ),
                ),
                vGap(32),
                Text(
                  s.email,
                  style: AppTextStyles.font16BlackBold.copyWith(fontSize: 14.sp),
                ),
                vGap(8),
                CustomTextFormField(
                  controller: cubit.loginEmailController,
                  hintText: s.emailHint,
                  textInputType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) return s.requiredField;
                    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                      return s.invalidEmail;
                    }
                    return null;
                  },
                ),
                vGap(20),
                Text(
                  s.password,
                  style: AppTextStyles.font16BlackBold.copyWith(fontSize: 14.sp),
                ),
                vGap(8),
                CustomTextFormField(
                  controller: cubit.loginPasswordController,
                  hintText: s.passwordHint,
                  textInputType: TextInputType.visiblePassword,
                  validator: (value) {
                    if (value == null || value.isEmpty) return s.requiredField;
                    if (value.length < 8) return s.passwordTooShort;
                    return null;
                  },
                ),
                vGap(24),
                CustomButton(
                  text: s.login,
                  radius: 12.r,
                  height: 56.h,
                  onPressed: () {
                    // Trigger validation if needed, or rely on form
                    cubit.login();
                  },
                ),
                vGap(32),
                Center(
                  child: Text(
                    s.dontHaveAnAccount,
                    style: AppTextStyles.font14grayRegular.copyWith(
                      color: Colors.blueGrey[400],
                    ),
                  ),
                ),
                vGap(16),
                SizedBox(
                  width: double.infinity,
                  height: 52.h,
                  child: OutlinedButton(
                    onPressed: () => context.push(SignUpView.routeName),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColors.grey.withAlpha((0.5 * 255).toInt())),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.auto_awesome, color: Colors.orangeAccent, size: 20),
                        hGap(8),
                        Text(
                          s.createAccount,
                          style: AppTextStyles.font16BlackBold.copyWith(
                            fontSize: 14.sp,
                            color: AppColors.teal,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
