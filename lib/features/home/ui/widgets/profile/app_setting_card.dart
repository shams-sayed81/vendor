import 'package:ebook/features/settings/views/toggle_language_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/helpers/app_decoration.dart';
import '../../../../../core/helpers/localization.dart';
import '../../../../../core/helpers/spacing.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../generated/l10n.dart';


class AppSettingCard extends StatefulWidget {
  final bool isAdmin ;

  const AppSettingCard({super.key, required this.isAdmin});

  @override
  State<AppSettingCard> createState() => _AppSettingCardState();
}

class _AppSettingCardState extends State<AppSettingCard> {
  bool isDarkModeOn = false;
  bool isNotificationsOn = false;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(16),
      decoration: AppDecorations.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.settings, color: widget.isAdmin? Colors.purple: AppColors.teal, size: 25.sp),
              hGap(10),
              Text(s.appSettings, style: AppTextStyles.font20BlackRegular),
            ],
          ),
          vGap(15),
          _buildRow(
            subTitle: s.notificationsDesc,

            title: s.notifications,
            icon: Icons.notifications_none,
            onTap: () {},
            widget: Switch(
              activeThumbColor: widget.isAdmin? Colors.purple: AppColors.teal,
              value: isNotificationsOn,
              onChanged: (value) {
                setState(() {
                  isNotificationsOn = value;
                });
              },
            ),
          ),
          vGap(10),
          Divider(color: AppColors.grey, thickness: 2),
          _buildRow(
            subTitle: s.darkModeDesc,
            title: s.darkMode,
            icon: Icons.sunny,
            onTap: () {},
            widget: Switch(
              activeThumbColor: widget.isAdmin? Colors.purple: AppColors.teal,
              value: isDarkModeOn,
              onChanged: (value) {
                setState(() {
                  isDarkModeOn = value;
                });
              },
            ),
          ),
          vGap(10),
          Divider(color: AppColors.grey, thickness: 2),
          _buildRow(
            subTitle: isArabicLocale(context) ? 'العربية' : 'English',
            title: s.language,
            icon: Icons.language,
            onTap: () {
              ///  navigate to toggle screen
              context.push(ToggleLanguageView.routeName);
            },
            widget: Icon(
              isArabicLocale(context)
                  ? Icons.arrow_back_ios_outlined
                  : Icons.arrow_forward_ios_rounded,
              size: 20.sp,
              color: AppColors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow({
    required String title,
    required String subTitle,
    required IconData icon,
    required Widget widget,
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
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.font16BlackRegular),
                vGap(10),
                Text(subTitle, style: AppTextStyles.font14grayRegular),
              ],
            ),
            const Spacer(),
            widget,
          ],
        ),
      ),
    );
  }
}
