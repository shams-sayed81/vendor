import 'package:ebook/core/helpers/app_decoration.dart';
import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:ebook/features/home/ui/widgets/profile/subscription_card.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/l10n.dart';

class ProfileAppBar extends StatelessWidget {
  final int totalBooks;
  final int reading;
  final int finished;
  final String fullName;
  final String email;
  final bool isAdmin;

  const ProfileAppBar({
    super.key,
    required this.totalBooks,
    required this.reading,
    required this.finished,
    required this.fullName,
    required this.email,
    required this.isAdmin
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 40, horizontal: 20),
          decoration: AppDecorations.containerDecoration.copyWith(
            gradient: LinearGradient(
              colors: isAdmin
                  ? [AppColors.purple, AppColors.indigo]
                  : [AppColors.emerald, AppColors.teal],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.my_profile, style: AppTextStyles.font20WhiteRegular),
              vGap(20),
              Row(
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 45, color: Colors.black),
                  ),
                  hGap(15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        /// user name
                        fullName,
                        style: AppTextStyles.font16WhiteBold,
                      ),
                      Text(
                        /// user email
                        email,
                        style: AppTextStyles.font16WhiteRegular,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        Transform.translate(offset: Offset(0, -25),
        child: SubscriptionCard(),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            //todo Administrator Account container ----------------------------
            if (isAdmin) Container(),
            _buildStatCard(totalBooks.toString(), s.books),
            _buildStatCard(reading.toString(), s.reading),
            _buildStatCard(finished.toString(), s.finished),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(String number, String label) {
    return Container(
      padding: EdgeInsets.all(25),
      margin: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(blurRadius: 6, color: Colors.black45, offset: Offset(0, 3)),
        ],
      ),
      child: Column(
        children: [
          Text(number, style: AppTextStyles.font16BlackBold),
          Text(label, style: AppTextStyles.font14grayRegular),
        ],
      ),
    );
  }
}
