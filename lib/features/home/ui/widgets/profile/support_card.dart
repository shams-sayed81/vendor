import 'package:ebook/core/helpers/app_decoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/helpers/localization.dart';
import '../../../../../core/helpers/spacing.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../generated/l10n.dart';

class SupportCard extends StatefulWidget {
  final VoidCallback onSupport;
  final VoidCallback onTerms;
  final VoidCallback onPrivacy;
  final VoidCallback onAbout;
  const SupportCard({super.key, required this.onSupport, required this.onTerms, required this.onPrivacy, required this.onAbout});

  @override
  State<SupportCard> createState() => _SupportCardState();
}

class _SupportCardState extends State<SupportCard> {
  @override
  Widget build(BuildContext context) {
    final s=S.of(context);
    return Container(
      decoration: AppDecorations.cardDecoration,
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          _buildRow(title: s.helpSupport,  onTap: widget.onSupport),
          _buildRow(title: s.termsOfService,  onTap: widget.onTerms),
          _buildRow(title: s.privacyPolicy,  onTap: widget.onPrivacy),
          _buildRow(title: s.aboutAlmashreq,  onTap: widget.onAbout),
        ],
      ),
    );
  }

  Widget _buildRow({
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      hoverColor: AppColors.grey,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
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
