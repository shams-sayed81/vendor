import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:ebook/core/widgets/custom_button.dart';
import 'package:ebook/core/widgets/custom_text_feild.dart';
import 'package:ebook/features/auth/logic/auth_cubit.dart';
import 'package:ebook/features/auth/logic/auth_state.dart';
import 'package:ebook/features/auth/ui/views/login_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../generated/l10n.dart';

class SignUpViewBody extends StatelessWidget {
  const SignUpViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final cubit = context.read<AuthCubit>();

    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        return SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            children: [
              vGap(40),
              // Logo/Icon top
              CircleAvatar(
                radius: 24.r,
                backgroundColor: AppColors.teal,
                child: const Icon(Icons.storefront, color: Colors.white, size: 24),
              ),
              vGap(16),
              Text(
                s.createAccountTitle,
                style: AppTextStyles.font16BlackBold.copyWith(
                  fontSize: 32.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
              vGap(8),
              Text(
                s.joinCommunity,
                style: AppTextStyles.font14grayRegular.copyWith(fontSize: 16.sp),
              ),
              vGap(40),
              LayoutBuilder(
                builder: (context, constraints) {
                  bool isWide = constraints.maxWidth > 800;
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: _buildFormCard(context, s, cubit),
                      ),
                      if (isWide) ...[
                        hGap(40),
                        const Expanded(
                          flex: 1,
                          child: SignUpSidebar(),
                        ),
                      ],
                    ],
                  );
                },
              ),
              vGap(40),
              // Mobile only sidebar-like content at bottom if not wide
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth <= 800) {
                    return const SignUpSidebar();
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFormCard(BuildContext context, S s, AuthCubit cubit) {
    return Container(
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
      child: Column(
        children: [
          // Step Header
          _buildStepHeader(context, s, cubit),
          // Form Content
          Padding(
            padding: EdgeInsets.all(32.w),
            child: _buildStepContent(context, s, cubit),
          ),
        ],
      ),
    );
  }

  Widget _buildStepHeader(BuildContext context, S s, AuthCubit cubit) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColors.teal,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStepIndicator(1, s.personalInfo, cubit.currentStep >= 0),
          _buildStepLine(cubit.currentStep >= 1),
          _buildStepIndicator(2, s.accountSetup, cubit.currentStep >= 1),
          _buildStepLine(cubit.currentStep >= 2),
          _buildStepIndicator(3, s.confirmation, cubit.currentStep >= 2),
        ],
      ),
    );
  }

  Widget _buildStepIndicator(int stepNum, String label, bool isActive) {
    return Column(
      children: [
        CircleAvatar(
          radius: 14.r,
          backgroundColor: isActive ? Colors.white : Colors.white.withAlpha((0.3 * 255).toInt()),
          child: isActive && stepNum <= 0 // logic for checkmark if done
              ? const Icon(Icons.check, color: AppColors.teal, size: 16)
              : Text(
                  "$stepNum",
                  style: TextStyle(
                    color: isActive ? AppColors.teal : Colors.white70,
                    fontWeight: FontWeight.bold,
                    fontSize: 12.sp,
                  ),
                ),
        ),
        vGap(4),
        Text(
          label,
          style: AppTextStyles.font14grayRegular.copyWith(
            color: isActive ? Colors.white : Colors.white70,
            fontSize: 10.sp,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildStepLine(bool isActive) {
    return Expanded(
      child: Container(
        height: 2,
        margin: EdgeInsets.only(bottom: 16.h),
        color: isActive ? Colors.white : Colors.white.withAlpha((0.3 * 255).toInt()),
      ),
    );
  }

  Widget _buildStepContent(BuildContext context, S s, AuthCubit cubit) {
    switch (cubit.currentStep) {
      case 0:
        return _StepOne(s: s, cubit: cubit);
      case 1:
        return _StepTwo(s: s, cubit: cubit);
      case 2:
        return _StepThree(s: s, cubit: cubit);
      default:
        return _StepOne(s: s, cubit: cubit);
    }
  }
}

class _StepOne extends StatelessWidget {
  final S s;
  final AuthCubit cubit;
  const _StepOne({required this.s, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: cubit.signupFormKeyStep1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            s.personalInfo,
            style: AppTextStyles.font16BlackBold.copyWith(fontSize: 24.sp),
          ),
          vGap(8),
          Text(s.joinCommunity, style: AppTextStyles.font14grayRegular),
          vGap(32),
          Text(s.fullNameEn, style: AppTextStyles.font16BlackBold.copyWith(fontSize: 12.sp)),
          vGap(8),
          CustomTextFormField(
            controller: cubit.signupNameEnController,
            hintText: s.englishNameHint,
            textInputType: TextInputType.name,
          ),
          vGap(20),
          Text(s.fullNameArOptional, style: AppTextStyles.font16BlackBold.copyWith(fontSize: 12.sp)),
          vGap(8),
          CustomTextFormField(
            controller: cubit.signupNameArController,
            hintText: s.arabicNameHint,
            textInputType: TextInputType.name,
            validator: (v) => null, // Optional
          ),
          vGap(20),
          Text(s.phoneNumber, style: AppTextStyles.font16BlackBold.copyWith(fontSize: 12.sp)),
          vGap(8),
          CustomTextFormField(
            controller: cubit.signupPhoneController,
            hintText: s.phoneNumberHint,
            textInputType: TextInputType.phone,
          ),
          vGap(32),
          CustomButton(
            text: s.continueText,
            onPressed: () => cubit.nextStep(),
            radius: 12.r,
          ),
          vGap(24),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(s.alreadyHaveAccount, style: AppTextStyles.font14grayRegular),
                TextButton(
                  onPressed: () => context.push(LoginView.routeName),
                  child: Text(
                    s.login,
                    style: AppTextStyles.font16BlackBold.copyWith(color: AppColors.teal),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StepTwo extends StatelessWidget {
  final S s;
  final AuthCubit cubit;
  const _StepTwo({required this.s, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: cubit.signupFormKeyStep2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            s.accountSetup,
            style: AppTextStyles.font16BlackBold.copyWith(fontSize: 24.sp),
          ),
          vGap(8),
          Text(s.enterEmailPassword, style: AppTextStyles.font14grayRegular),
          vGap(32),
          Text(s.email, style: AppTextStyles.font16BlackBold.copyWith(fontSize: 12.sp)),
          vGap(8),
          CustomTextFormField(
            controller: cubit.signupEmailController,
            hintText: s.emailHint,
            textInputType: TextInputType.emailAddress,
          ),
          vGap(20),
          Text(s.password, style: AppTextStyles.font16BlackBold.copyWith(fontSize: 12.sp)),
          vGap(8),
          CustomTextFormField(
            controller: cubit.signupPasswordController,
            hintText: s.passwordHint,
            textInputType: TextInputType.visiblePassword,
          ),
          vGap(20),
          Text(s.confirmPassword, style: AppTextStyles.font16BlackBold.copyWith(fontSize: 12.sp)),
          vGap(8),
          CustomTextFormField(
            controller: cubit.signupConfirmPasswordController,
            hintText: s.passwordHint,
            textInputType: TextInputType.visiblePassword,
            validator: (v) {
              if (v != cubit.signupPasswordController.text) return s.passwordsDontMatch;
              return null;
            },
          ),
          vGap(32),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => cubit.previousStep(),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                  ),
                  child: Text(s.backText, style: AppTextStyles.font16BlackBold),
                ),
              ),
              hGap(16),
              Expanded(
                child: CustomButton(
                  text: s.continueText,
                  onPressed: () => cubit.nextStep(),
                  radius: 12.r,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StepThree extends StatelessWidget {
  final S s;
  final AuthCubit cubit;
  const _StepThree({required this.s, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          s.reviewConfirm,
          style: AppTextStyles.font16BlackBold.copyWith(fontSize: 24.sp),
        ),
        vGap(8),
        Text(s.reviewInfoDesc, style: AppTextStyles.font14grayRegular),
        vGap(32),
        Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: AppColors.teal.withAlpha((0.05 * 255).toInt()),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: AppColors.teal.withAlpha((0.2 * 255).toInt())),
          ),
          child: Column(
            children: [
              _buildSummaryRow(s.fullNameEn, cubit.signupNameEnController.text),
              _buildSummaryRow(s.email, cubit.signupEmailController.text),
              _buildSummaryRow(s.phoneNumber, cubit.signupPhoneController.text),
              _buildSummaryRow(s.accountType, s.customer),
            ],
          ),
        ),
        vGap(32),
        Row(
          children: [
            Checkbox(
              value: cubit.isAgreedToTerms,
              onChanged: (v) => cubit.updateAgreement(v ?? false),
              activeColor: AppColors.teal,
            ),
            Expanded(
              child: Text(s.agreeTerms, style: AppTextStyles.font14grayRegular),
            ),
          ],
        ),
        vGap(32),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => cubit.previousStep(),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                ),
                child: Text(s.backText, style: AppTextStyles.font16BlackBold),
              ),
            ),
            hGap(16),
            Expanded(
              child: CustomButton(
                text: s.createAccount,
                onPressed: cubit.isAgreedToTerms ? () => cubit.signUp() : null,
                radius: 12.r,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.font14grayRegular),
          Text(value, style: AppTextStyles.font16BlackBold.copyWith(fontSize: 14.sp)),
        ],
      ),
    );
  }
}

class SignUpSidebar extends StatelessWidget {
  const SignUpSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.wb_sunny_outlined, color: Colors.orangeAccent, size: 24),
            hGap(12),
            Text(
              s.whyMarketPro,
              style: AppTextStyles.font16BlackBold.copyWith(fontSize: 20.sp),
            ),
          ],
        ),
        vGap(8),
        Text(s.joinCommunity, style: AppTextStyles.font14grayRegular),
        vGap(24),
        _buildBenefitCell(
          icon: Icons.inventory_2_outlined,
          title: s.thousandsOfProducts,
          subtitle: s.shopFromSellers,
          color: Colors.blue[50]!,
          iconColor: Colors.blue,
        ),
        _buildBenefitCell(
          icon: Icons.verified_user_outlined,
          title: s.secureShopping,
          subtitle: s.secureProtectedOrders,
          color: AppColors.emerald.withAlpha((0.1 * 255).toInt()),
          iconColor: AppColors.emerald,
        ),
        _buildBenefitCell(
          icon: Icons.auto_fix_high_outlined,
          title: s.jointOrders,
          subtitle: s.orderMultipleSellers,
          color: Colors.purple[50]!,
          iconColor: Colors.purple,
        ),
        _buildBenefitCell(
          icon: Icons.language,
          title: s.arabicEnglish,
          subtitle: s.fullBilingualSupport,
          color: Colors.orange[50]!,
          iconColor: Colors.orange,
        ),
        vGap(32),
        Container(
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: Colors.blue[50]!,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.shield_outlined, color: Colors.blue),
                  hGap(12),
                  Text(
                    s.dataSafe,
                    style: AppTextStyles.font16BlackBold.copyWith(fontSize: 14.sp, color: Colors.blue[900]),
                  ),
                ],
              ),
              vGap(12),
              Text(
                s.dataSafeDesc,
                style: AppTextStyles.font14grayRegular.copyWith(color: Colors.blue[700], fontSize: 13.sp),
              ),
            ],
          ),
        ),
        vGap(24),
        Container(
          width: double.infinity,
          height: 60.h,
          child: OutlinedButton(
            onPressed: () => context.push(LoginView.routeName),
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: AppColors.grey.withAlpha((0.3 * 255).toInt())),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(s.signInToYourAccount, style: AppTextStyles.font14grayRegular),
                hGap(8),
                const Icon(Icons.arrow_forward, size: 16),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBenefitCell({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required Color iconColor,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.grey.withAlpha((0.2 * 255).toInt())),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12.r)),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          hGap(16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.font16BlackBold.copyWith(fontSize: 14.sp)),
                Text(subtitle, style: AppTextStyles.font14grayRegular.copyWith(fontSize: 12.sp)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
