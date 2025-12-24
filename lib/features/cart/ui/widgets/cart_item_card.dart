import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../data/models/cart_model.dart';

class CartItemCard extends StatelessWidget {
  final CartItemModel item;
  final Function(int) onUpdateQuantity;
  final VoidCallback onDelete;

  const CartItemCard({
    super.key,
    required this.item,
    required this.onUpdateQuantity,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // PRODUCT IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: Image.network(
              item.productImage,
              width: 80.w,
              height: 80.w,
              fit: BoxFit.cover,
            ),
          ),
          hGap(16),
          // ITEM DETAILS
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        item.productName,
                        style: AppTextStyles.font16BlackBold,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    GestureDetector(
                      onTap: onDelete,
                      child: Icon(
                        Icons.delete_outline,
                        color: AppColors.red.withValues(alpha:0.7),
                        size: 20.sp,
                      ),
                    ),
                  ],
                ),
                if (item.sellerName != null) ...[
                  vGap(4),
                  Text(
                    item.sellerName!,
                    style: AppTextStyles.font14grayRegular.copyWith(fontSize: 12.sp),
                  ),
                ],
                vGap(8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "EG${item.price.toStringAsFixed(2)}",
                      style: AppTextStyles.font14BlackRegular.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.blue,
                      ),
                    ),
                    // QUANTITY CONTROLS
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        children: [
                          _buildQuantityBtn(
                            icon: Icons.remove,
                            onTap: () => onUpdateQuantity(-1),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12.w),
                            child: Text(
                              "${item.quantity}",
                              style: AppTextStyles.font14BlackRegular.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          _buildQuantityBtn(
                            icon: Icons.add,
                            onTap: () => onUpdateQuantity(1),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityBtn({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(6.w),
        child: Icon(icon, size: 16.sp, color: AppColors.black),
      ),
    );
  }
}
