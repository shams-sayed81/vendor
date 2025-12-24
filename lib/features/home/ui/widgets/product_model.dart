import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/helpers/spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../generated/l10n.dart';
import '../../manager/favorites/favorites_cubit.dart';
import '../../manager/home_state.dart';
import '../views/product_details_view.dart';
import '../../../cart/logic/cart_cubit.dart';
import '../../../cart/data/models/cart_model.dart';

class ProductCard extends StatelessWidget {
  final MarketProduct product;

  const ProductCard({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260.w,
      margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha:0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // IMAGE SECTION
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
                child: Image.network(
                  product.image,
                  height: 180.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              // NEW BADGE
              if (product.isNew)
                Positioned(
                  top: 10.h,
                  left: 10.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                    decoration: BoxDecoration(
                      color: AppColors.emerald,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Text(
                      S.of(context).newArrivals,
                      style: AppTextStyles.font14WhiteRegular.copyWith(
                        fontSize: 9.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

              // FAVORITE ICON
              Positioned(
                top: 10.h,
                right: 10.w,
                child: BlocSelector<FavoritesCubit, FavoritesState, bool>(
                  selector: (state) => state.favoriteProductIds.contains(product.id),
                  builder: (context, isFavorite) {
                    return GestureDetector(
                      onTap: () => context.read<FavoritesCubit>().toggleFavorite(product.id),
                      child: Container(
                        height: 32.w,
                        width: 32.w,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.black.withValues(alpha:0.1),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite ? AppColors.pink : AppColors.grey,
                          size: 18.sp,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),

          Padding(
            padding: EdgeInsets.all(12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: AppTextStyles.font16BlackBold.copyWith(
                    fontSize: 15.sp,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                vGap(2),
                Text(
                  product.brand,
                  style: AppTextStyles.font14grayRegular.copyWith(
                    fontSize: 11.sp,
                  ),
                ),
                vGap(4),
                Row(
                  children: [
                    Row(
                      children: List.generate(
                        5,
                        (index) => Icon(
                          Icons.star,
                          color: index < product.rating.floor()
                              ? Colors.orange
                              : Colors.grey.shade300,
                          size: 12.sp,
                        ),
                      ),
                    ),
                    hGap(4),
                    Text(
                      "(${product.reviewCount})",
                      style: AppTextStyles.font14grayRegular.copyWith(
                        fontSize: 10.sp,
                      ),
                    ),
                  ],
                ),
                vGap(10),
                Text(
                  "EG${product.price.toStringAsFixed(2)}",
                  style: AppTextStyles.font16BlackBold.copyWith(
                    fontSize: 16.sp,
                  ),
                ),
                vGap(12),
                Row(
                  children: [
                    // DETAILS BUTTON
                    Expanded(
                      flex: 4,
                      child: SizedBox(
                        height: 36.h,
                        child: OutlinedButton(
                          onPressed: () {
                            context.push(ProductDetailsView.routeName, extra: product);
                          },
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Colors.blue.shade100),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            padding: EdgeInsets.zero,
                          ),
                          child: Text(
                            S.of(context).details,
                            style: AppTextStyles.font14BlackRegular.copyWith(
                              fontSize: 12.sp,
                              color: Colors.blueGrey,
                            ),
                          ),
                        ),
                      ),
                    ),
                    hGap(8),
                    // ADD BUTTON
                    Expanded(
                      flex: 5,
                      child: SizedBox(
                        height: 36.h,
                        child: ElevatedButton(
                          onPressed: () {
                            context.read<CartCubit>().addItem(
                                  CartItemModel(
                                    id: product.id,
                                    productName: product.name,
                                    productImage: product.image,
                                    price: product.price,
                                    quantity: 1,
                                    sellerName: product.brand,
                                  ),
                                );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(S.of(context).added_to_cart),
                                duration: const Duration(seconds: 1),
                                backgroundColor: AppColors.emerald,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.pink,
                            foregroundColor: AppColors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            padding: EdgeInsets.zero,
                            elevation: 0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.shopping_cart_outlined, size: 16.sp),
                              hGap(4),
                              Text(
                                S.of(context).add,
                                style: AppTextStyles.font14WhiteRegular.copyWith(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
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
}

