import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:ebook/core/widgets/custom_button.dart';
import 'package:ebook/core/widgets/custom_outlined_button.dart';
import 'package:ebook/core/widgets/custom_text_feild.dart';
import 'package:ebook/features/auth/ui/views/sign_up_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../generated/l10n.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  late TextEditingController emailController;
  late TextEditingController passController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailController=TextEditingController();
    passController=TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    passController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return SingleChildScrollView(
      padding: EdgeInsets.only(top: 100 , right: 16, left: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.menu_book, color: AppColors.teal, size: 70.sp),
          vGap(10),
          Text(s.welcomeBack, style: AppTextStyles.font16BlackRegular),
          vGap(10),
          Text(s.signInToContinue, style: AppTextStyles.font14grayRegular),
          vGap(20),
          Align(
            alignment: AlignmentDirectional.topStart,
            child: Text(s.email, style: AppTextStyles.font16BlackBold),
          ),
          vGap(10),
          CustomTextFormField(
            controller: emailController,
            hintText: 'your.email@emaple.com',
            textInputType: TextInputType.emailAddress,
            validator: (v) {},
          ),
          vGap(20),
          Align(
            alignment: AlignmentDirectional.topStart,
            child: Text(s.password, style: AppTextStyles.font16BlackBold),
          ),
          vGap(10),
          CustomTextFormField(
            controller: passController,
            hintText: '********',
            textInputType: TextInputType.visiblePassword,
            validator: (v) {},
          ),
          Align(
            alignment: AlignmentDirectional.topEnd,
            child: TextButton(
              onPressed: () {},
              child: Text(
                s.forgotPassword,
                style: AppTextStyles.font16BlackBold.copyWith(
                  color: AppColors.teal,
                ),
              ),
            ),
          ),
          vGap(10),
          CustomButton(text: s.login, onPressed: () {}),
          vGap(20),
          Row(
            children: [
              Expanded(child: Divider(color: AppColors.grey, thickness: 1)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  s.orContinueWith,
                  style: AppTextStyles.font14grayRegular,
                ),
              ),
              Expanded(child: Divider(color: AppColors.grey, thickness: 1)),
            ],
          ),
          vGap(20),
          CustomOutlinedButton(
            onPressed: () {},
            icon: SvgPicture.asset('assets/images/google.svg', width: 30),
            text: 'Google',
          ),
          vGap(10),
          CustomOutlinedButton(
            onPressed: () {},
            icon: SvgPicture.asset('assets/images/ios.svg', width: 30),
            text: 'Apple ID',
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(s.dontHaveAnAccount, style: AppTextStyles.font14grayRegular),
              TextButton(
                onPressed: () => context.go(SignUpView.routeName),
                child: Text(
                  s.signUp,
                  style: AppTextStyles.font16BlackBold.copyWith(
                    color: AppColors.teal,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
