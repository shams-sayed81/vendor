import 'package:ebook/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/cubit/language/language_cubit.dart';
import '../../../core/helpers/app_decoration.dart';
import '../../../core/helpers/spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../generated/l10n.dart';


class ToggleLanguageViewBody extends StatefulWidget {
  const ToggleLanguageViewBody({super.key});

  @override
  State<ToggleLanguageViewBody> createState() => _ToggleLanguageViewBodyState();
}

class _ToggleLanguageViewBodyState extends State<ToggleLanguageViewBody> {
  late String selectedLang;

  @override
  void initState() {
    super.initState();

    final langCubit = context.read<LanguageCubit>();
    selectedLang = langCubit.isArabic == true ? 'ar' : 'en';
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final langCubit = context.read<LanguageCubit>();

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 40, horizontal: 20),
          decoration: AppDecorations.containerDecoration,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () => context.pop(),
                icon: Icon(
                langCubit.isArabic == true
                ? Icons.arrow_forward
                    : Icons.arrow_back,
                color: AppColors.white,
                size: 25.sp,
                ),
              ),
              vGap(20),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.teal.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.language, size: 45, color: Colors.white),
                  ),
                  hGap(15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.language,
                        style: AppTextStyles.font16WhiteBold.copyWith(
                          fontSize: 20.sp,
                        ),
                      ),
                      Text(
                        s.text,
                        style: AppTextStyles.font16WhiteRegular,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),

        Transform.translate(
          offset: Offset(0, -25),
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 25),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  blurRadius: 6,
                  color: Colors.black45,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              children: [
                _buildRow(
                  title: s.english,
                  subTitle: 'English',
                  isSelected: selectedLang == 'en',
                  onTap: () {
                    setState(() => selectedLang = 'en');
                    langCubit.setLanguage(false); // EN
                  },
                ),
                Divider(),
                _buildRow(
                  title: s.arabic,
                  subTitle: 'العربية',
                  isSelected: selectedLang == 'ar',
                  onTap: () {
                    setState(() => selectedLang = 'ar');
                    langCubit.setLanguage(true); // AR
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRow({
    required VoidCallback onTap,
    required String title,
    required String subTitle,
    required bool isSelected,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.teal.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.language, size: 30, color: AppColors.teal),
            ),
            hGap(10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.font20BlackRegular,
                ),
                Text(
                  subTitle,
                  style: AppTextStyles.font16BlackRegular.copyWith(
                    color: AppColors.grey,
                  ),
                ),
              ],
            ),
            const Spacer(),

            if (isSelected)
              Icon(
                Icons.check,
                color: AppColors.teal,
                size: 30,
              ),
          ],
        ),
      ),
    );
  }
}
