import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/cubit/language/language_cubit.dart';
import '../../../core/helpers/app_decoration.dart';
import '../../../core/helpers/spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/custom_expantion_tile.dart';
import '../../../generated/l10n.dart';

class HelpViewBody extends StatefulWidget {
  const HelpViewBody({super.key});

  @override
  State<HelpViewBody> createState() => _HelpViewBodyState();
}

class _HelpViewBodyState extends State<HelpViewBody> {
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
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(15),
                  decoration: AppDecorations.cardDecoration,
                  child: TextFormField(
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      prefixIcon: Icon(
                        Icons.search,
                        color: AppColors.grey,
                        size: 30,
                      ),
                      hintText: s.searchHint,
                      hintStyle: AppTextStyles.font14grayRegular,
                      fillColor: Colors.grey.shade200,
                      filled: true,
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
                vGap(15),
                Text('data', style: AppTextStyles.font20BlackRegular),
                vGap(15),
                _buildHelpCard(icon: Icons.email_outlined, title: 'sad', subTitle: 'a', description: 'asd'),
                vGap(15),
                _buildHelpCard(icon: Icons.phone, title: 'sad', subTitle: 'a', description: 'asd'),
                vGap(15),
                Text('data', style: AppTextStyles.font16BlackRegular),
                vGap(10),
                CustomExpansionTile(title: 'Hhh', disc: 'hh',),

              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHelpCard({
    required IconData icon,
    required String title,
    required String subTitle,
    required String description,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: AppDecorations.cardDecoration.copyWith(
        boxShadow: [],
        border: Border.all(color: AppColors.grey)
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: AppColors.teal.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: AppColors.teal),
          ),
          hGap(10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.font20BlackRegular),
              Text(
                subTitle,
                style: AppTextStyles.font16BlackRegular.copyWith(
                  color: Colors.green,
                ),
              ),
              Text(description , style: AppTextStyles.font14grayRegular,),
            ],
          ),
        ],
      ),
    );
  }
}
