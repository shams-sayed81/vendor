import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/helpers/localization.dart';
import '../../../../../core/helpers/spacing.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../data/models/cart_item_model.dart';



class CartItem extends StatelessWidget {
  final CartItemModel item;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onRemove;
  const CartItem({
    super.key,
    required this.item,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      margin: EdgeInsets.symmetric(vertical: 8.h),
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 80.w,
                  height: 100.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    image: const DecorationImage(
                      image: AssetImage('assets/images/books.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                if ((item.book.discount ?? 0) > 0)
                  Positioned(
                    top: -6.h,
                    right: -6.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        borderRadius: BorderRadius.circular(12)
                      ),
                      child: Text(
                        '-${item.book.discount}% ',
                        style: AppTextStyles.font14WhiteRegular,
                      ),
                    ),
                  ),
              ],
            ),
            hGap(12.w),

            Expanded(
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(item.book.name??'', style: AppTextStyles.font16BlackBold),
                      vGap(4.h),
                      Text(item.book.author??'', style: AppTextStyles.font14grayRegular),
                      vGap(8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                          children: [
                            _quantityButton(
                              icon: Icons.remove,
                              onTap: onDecrease,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 6.h,
                              ),
                              child: Text(
                                item.quantity.toString(),
                                style: AppTextStyles.font16BlackBold,
                              ),
                            ),
                            _quantityButton(
                              isGreen: true,
                              icon: Icons.add,
                              onTap: onIncrease,
                            ),
                          ],
                        ),
                          Spacer(),
                           Text('${item.totalPrice} ARD' , style: AppTextStyles.font14grayRegular.copyWith(color: Colors.green),),


                          hGap(8.w),
                        ],
                      ),
                    ],
                  ),
                  Positioned(
                    top: 2,
                    left: isArabicLocale(context) ? 0 : null,
                    right: isArabicLocale(context) ? null : 0,
                    child: IconButton(
                      icon: Icon(Icons.delete_sharp, color: AppColors.grey),
                      onPressed: onRemove,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _quantityButton({
    required IconData icon,
    required VoidCallback onTap,
    bool isGreen = false,
  }) {
    return InkWell(
      hoverColor:  isGreen
          ? Colors.green.withValues(alpha: 0.5)
          : Colors.grey.shade200,
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: isGreen
              ? Colors.green.withValues(alpha: 0.3)
              : Colors.grey.shade100,
        ),
        child: Icon(
          icon,
          size: 18.sp,
          color: isGreen ? Colors.green : AppColors.black,
        ),
      ),
    );
  }
}
