import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/cubit/language/language_cubit.dart';
import '../../../core/helpers/app_decoration.dart';
import '../../../core/helpers/spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../generated/l10n.dart';

class PolicyViewBody extends StatefulWidget {
  const PolicyViewBody({super.key});

  @override
  State<PolicyViewBody> createState() => _PolicyViewBodyState();
}

class _PolicyViewBodyState extends State<PolicyViewBody> {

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
                    child: Icon(
                      Icons.question_mark,
                      size: 45,
                      color: Colors.white,
                    ),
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
                      Text(s.text, style: AppTextStyles.font16WhiteRegular),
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
            height: MediaQuery.sizeOf(context).height*0.5,
            width: double.infinity,
            padding: EdgeInsets.all(16),
            margin: EdgeInsets.all(16),
            decoration: AppDecorations.cardDecoration,
            child: SingleChildScrollView(
              child: Column(),
            ),
          ),
        ),
      ],
    );
  }
}
