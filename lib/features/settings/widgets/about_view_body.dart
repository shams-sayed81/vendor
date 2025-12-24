import 'package:ebook/core/helpers/app_decoration.dart';
import 'package:ebook/core/helpers/spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/cubit/language/language_cubit.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../generated/l10n.dart';

class AboutViewBody extends StatefulWidget {
  const AboutViewBody({super.key});

  @override
  State<AboutViewBody> createState() => _AboutViewBodyState();
}

class _AboutViewBodyState extends State<AboutViewBody> {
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
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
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
            offset: Offset(0, -20),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              decoration: AppDecorations.cardDecoration,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20),
                    decoration: AppDecorations.containerDecoration.copyWith(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(14),
                        topRight: Radius.circular(14),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          backgroundColor: AppColors.white,
                          radius: 35,
                          child: Icon(
                            Icons.menu_book_outlined,
                            color: AppColors.teal,
                            size: 30.sp,
                          ),
                        ),
                        vGap(10),
                        Text(
                          'Al-Mashreq',
                          style: AppTextStyles.font20WhiteRegular,
                        ),
                        vGap(10),
                        Text('data', style: AppTextStyles.font20WhiteRegular),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: Text(
                      'Description',
                      style: AppTextStyles.font16BlackRegular,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.symmetric(horizontal: 20),
            decoration: AppDecorations.cardDecoration,
            child: Column(
              children: [
                Text('our impact', style: AppTextStyles.font16BlackRegular),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: _buildContainer(title: 'title', number: 5)),
                    Expanded(child: _buildContainer(title: 'title', number: 5)),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: _buildContainer(title: 'title', number: 5)),
                    Expanded(child: _buildContainer(title: 'title', number: 5)),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.all(20),
            decoration: AppDecorations.cardDecoration,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('What we offer', style: AppTextStyles.font16BlackRegular),
                vGap(15),
                _buildRow(
                  icon: Icons.menu_book_outlined,
                  title: 'title',
                  subTitle: 'subTitle',
                ),
                _buildRow(
                  icon: Icons.favorite_border,
                  title: 'title',
                  subTitle: 'subTitle',
                ),
                _buildRow(
                  icon: Icons.people_alt_outlined,
                  title: 'title',
                  subTitle: 'subTitle',
                ),
                _buildRow(
                  icon: Icons.access_time,
                  title: 'title',
                  subTitle: 'subTitle',
                ),
              ],
            ),
          ),

          Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.symmetric(horizontal: 20),
            decoration: AppDecorations.cardDecoration,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('data', style: AppTextStyles.font20BlackRegular),
                vGap(10),
                Text(
                  'data',
                  style: AppTextStyles.font16BlackRegular.copyWith(
                    color: AppColors.grey,
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.all(20),
            decoration: AppDecorations.cardDecoration,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Meet Our Team', style: AppTextStyles.font20BlackRegular),
                vGap(10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [_buildAvatar(), _buildAvatar()],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [_buildAvatar(), _buildAvatar()],
                ),
              ],
            ),
          ),

          Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.symmetric(horizontal: 20),
            decoration: AppDecorations.containerDecoration.copyWith(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Our Values', style: AppTextStyles.font20WhiteRegular),
                vGap(10),
                _buildRow(
                  isWhite: true,
                  icon: Icons.circle,
                  title: 'title',
                  subTitle: 'subTitle',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContainer({required String title, required double number}) {
    return Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.grey.shade100,
      ),
      child: Column(
        children: [
          Text(
            number.toString(),
            style: AppTextStyles.font16BlackRegular.copyWith(
              color: Colors.green,
            ),
          ),
          vGap(10),

          Text(title, style: AppTextStyles.font16BlackRegular),
        ],
      ),
    );
  }

  Widget _buildRow({
    required IconData icon,
    required String title,
    required String subTitle,
    bool isWhite = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.emerald.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: isWhite ? AppColors.white : AppColors.teal),
        ),
        hGap(15),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              title,
              style: isWhite
                  ? AppTextStyles.font20WhiteRegular
                  : AppTextStyles.font20BlackRegular,
            ),
            Text(
              subTitle,
              style: isWhite
                  ? AppTextStyles.font16WhiteRegular.copyWith(
                      color: Colors.white70,
                    )
                  : AppTextStyles.font16BlackRegular,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAvatar() {
    return Column(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundImage: AssetImage('assets/images/books.jpg'),
        ),
        vGap(10),
        Text('data', style: AppTextStyles.font20BlackRegular),
        Text(
          'data',
          style: AppTextStyles.font16BlackRegular.copyWith(
            color: AppColors.grey,
          ),
        ),
      ],
    );
  }
}
