import 'package:ebook/core/helpers/app_decoration.dart';
import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/helpers/localization.dart';
import '../../../../../generated/l10n.dart';


class AccountSettingCard extends StatefulWidget {
  final VoidCallback onEditProfile;
  final VoidCallback onChangePassword;
  final VoidCallback onOrderHistory;
  final bool isAdmin;
  const AccountSettingCard({super.key, required this.onEditProfile, required this.onChangePassword, required this.onOrderHistory, required this.isAdmin, });

  @override
  State<AccountSettingCard> createState() => _AccountSettingCardState();
}

class _AccountSettingCardState extends State<AccountSettingCard> {
  @override
  Widget build(BuildContext context) {
    final s =S.of(context);
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(16),
      decoration: AppDecorations.cardDecoration,
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.settings , color:widget.isAdmin? Colors.purple: AppColors.teal, size: 25.sp,),
                hGap(10),
                Text(s.accountSettings , style: AppTextStyles.font20BlackRegular,),


              ],
            ),
            vGap(15),
            _buildRow(title: s.editProfile, icon: Icons.person_outline, onTap: widget.onEditProfile),
            _buildRow(title: s.changePassword, icon: Icons.lock_outline, onTap: widget.onChangePassword),
            _buildRow(title: s.orderHistory, icon: Icons.shopping_bag_outlined, onTap: widget.onOrderHistory),
          ],
      ),
    );
  }

  Widget _buildRow({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      hoverColor: AppColors.grey,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            Icon(icon, color: AppColors.grey, size: 25.sp),
            hGap(10),
            Text(title, style: AppTextStyles.font16BlackRegular),
            const Spacer(),
            Icon(
              isArabicLocale(context)
                  ? Icons.arrow_back_ios_outlined
                  : Icons.arrow_forward_ios_rounded,
              size: 15.sp,
              color: AppColors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
