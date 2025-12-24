import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomOutlinedButton extends StatelessWidget {
  final void Function()? onPressed;
  final Widget? icon;
  final String text;
  final double width;
  final bool isRed;
  final bool suffix;
  const CustomOutlinedButton({
    super.key,
    required this.onPressed,
    this.icon,
    required this.text,
    this.width = double.infinity,
    this.isRed = false,
    this.suffix = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: 50,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: isRed ? AppColors.red : AppColors.grey),

          alignment: Alignment.center,
          backgroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null && !suffix) ...[
              icon!,
              hGap(10),
            ],
            Text(
              text,
              style: AppTextStyles.font16BlackBold.copyWith(
                color: isRed ? AppColors.red : AppColors.black,
              ),
            ),
            if (icon != null && suffix) ...[
              hGap(10),
              icon!,
            ],
          ],
        ),
      ),
    );
  }
}
