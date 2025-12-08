import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:ebook/core/widgets/custom_button.dart';
import 'package:ebook/features/onboarding/data/onboarding_model.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingItem extends StatelessWidget {
  final OnboardingModel onboardingModel;
  final VoidCallback? onNext;
  final VoidCallback? skip;
  final bool isLastPage;
  final PageController controller;

  const OnboardingItem({
    super.key,
    required this.onboardingModel,
    this.onNext,
    this.skip,
    this.isLastPage = false,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(10),
          height: height * .80,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: onboardingModel.colors),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(onboardingModel.icon, color: AppColors.white, size: 150),
              vGap(20),
              Text(
                onboardingModel.title,
                style: AppTextStyles.font20WhiteRegular,
              ),
              vGap(10),
              Text(
                textAlign: TextAlign.center,
                onboardingModel.subTitle,
                style: AppTextStyles.font14WhiteRegular,
              ),
            ],
          ),
        ),
        vGap(20),
        SmoothPageIndicator(
          effect: ExpandingDotsEffect(
            dotColor: AppColors.grey,
            activeDotColor: AppColors.teal,
             dotHeight: 10
          ),
          count: 3,
          controller: controller,
        ),
        vGap(20),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: CustomButton(
                  text: isLastPage ? 'Get Started' : 'Next',
                  onPressed:isLastPage ? skip: onNext,
                ),
              ),
              hGap(5),
              if (!isLastPage)
                Expanded(
                  child: CustomButton(
                    text: 'Skip',
                    onPressed: skip,
                    color: AppColors.grey,
                    textStyle: AppTextStyles.font14BlackRegular,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
