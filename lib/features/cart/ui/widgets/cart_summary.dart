import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class CartSummary extends StatelessWidget {
  final double subtotal;
  final double platformFee;
  final double deliveryFee;
  final double total;
  final VoidCallback onCheckout;

  const CartSummary({
    super.key,
    required this.subtotal,
    required this.platformFee,
    required this.deliveryFee,
    required this.total,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildSummaryRow(S.of(context).subtotal, subtotal),
          vGap(12),
          _buildSummaryRow(S.of(context).platformFee, platformFee),
          vGap(12),
          // _buildSummaryRow(S.of(context).deliveryFee, deliveryFee), // Optional
          const Divider(),
          vGap(12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                S.of(context).total,
                style: AppTextStyles.font16BlackBold.copyWith(fontSize: 18.sp),
              ),
              Text(
                "EG${total.toStringAsFixed(2)}",
                style: AppTextStyles.font16BlackBold.copyWith(
                  fontSize: 18.sp,
                  color: AppColors.blue,
                ),
              ),
            ],
          ),
          vGap(24),
          SizedBox(
            width: double.infinity,
            height: 52.h,
            child: ElevatedButton(
              onPressed: onCheckout,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                elevation: 0,
              ),
              child: Text(
                S.of(context).secure_checkout.toUpperCase(),
                style: AppTextStyles.font16WhiteBold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, double value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.font14grayRegular,
        ),
        Text(
          "EG${value.toStringAsFixed(2)}",
          style: AppTextStyles.font14BlackRegular.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
