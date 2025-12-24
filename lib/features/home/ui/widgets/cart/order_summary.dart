import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/helpers/spacing.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../generated/l10n.dart';



class OrderSummaryCard extends StatelessWidget {
  final double subtotal;
  final double total;
  final double tax;
  const OrderSummaryCard({super.key, required this.subtotal, required this.total, required this.tax,});

  @override
  Widget build(BuildContext context) {
    final s=S.of(context);
    return Container(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(10),
                decoration:BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color:  Colors.green.shade50
                ),
                child: Icon(
                  Icons.sell_outlined,
                  size: 25.sp,
                  color: Colors.green,
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                s.order_summary,
                style: AppTextStyles.font16BlackBold,
              ),
            ],
          ),
          vGap(16.h),
          _buildPriceRow(context, s.subtotal, subtotal),
          vGap(8.h),
          _buildPriceRow(context, s.tax, tax),
          vGap(12.h),
          Container(height: 1.h, color: AppColors.grey),
          vGap(12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                S.of(context).total,
                style: AppTextStyles.font16BlackBold.copyWith(fontSize: 18.sp),
              ),
            Text(total.toString() , style: AppTextStyles.font16BlackBold.copyWith(color: Colors.green),)
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(
      BuildContext context,
      String label,
      double amount, ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.font14grayRegular),
        Text(amount.toString())
      ],
    );
  }
}
