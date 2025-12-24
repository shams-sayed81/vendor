import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';
import '../../manager/home_cubit.dart';
import '../../manager/home_state.dart';
import '../../../cart/logic/cart_cubit.dart';
import '../../../cart/data/models/cart_model.dart';

class ProductDetailsView extends StatelessWidget {
  final MarketProduct product;
  const ProductDetailsView({super.key, required this.product});

  static const String routeName = '/product_details';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // PRODUCT IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: Image.network(
                product.image,
                width: double.infinity,
                height: 250.h,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(color: Colors.grey.shade100, height: 250.h),
              ),
            ),
            vGap(20),

            // SELLER BADGE
            _buildSellerBadge(context),
            vGap(12),

            // TITLE & BRAND
            Text(
              product.name,
              style: AppTextStyles.font20BlackRegular.copyWith(fontWeight: FontWeight.bold, fontSize: 24.sp),
            ),
            Text(
              product.brand,
              style: AppTextStyles.font14grayRegular,
            ),
            vGap(12),

            // PRICE
            Text(
              "EG${product.price.toStringAsFixed(2)}",
              style: AppTextStyles.font20BlackRegular.copyWith(
                color: AppColors.blue,
                fontWeight: FontWeight.bold,
                fontSize: 22.sp,
              ),
            ),
            vGap(16),

            // NEW & STOCK
            Row(
              children: [
                if (product.isNew)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: AppColors.emerald,
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Text(
                      S.of(context).newOrder,
                      style: TextStyle(color: Colors.white, fontSize: 10.sp, fontWeight: FontWeight.bold),
                    ),
                  ),
                hGap(12),
                Text(
                  S.of(context).stockCount(8), // Mock stock value
                  style: TextStyle(color: Colors.grey, fontSize: 12.sp),
                ),
              ],
            ),
            vGap(24),

            // DESCRIPTION BOX
            _buildInfoBox(
              context,
              title: S.of(context).description,
              content: product.description ?? S.of(context).noProductsFound,
            ),
            vGap(16),

            // SPECIFICATIONS BOX
            _buildSpecificationsBox(context),
            vGap(24),

            // ADD TO CART BUTTON
            _buildAddToCartButton(context),
            vGap(24),

            const Divider(),
            vGap(24),

            // REVIEWS SECTION
            _buildReviewsSection(context),
            vGap(32),

            // ADD REVIEW FORM
            _buildAddReviewForm(context),
            vGap(40),
          ],
        ),
      ),
    );
  }

  Widget _buildSellerBadge(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: Colors.black.withValues(alpha:0.1)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.storefront_outlined, size: 12.sp, color: Colors.grey),
          hGap(4),
          Text(
            "Accessory World", // Mock seller name
            style: TextStyle(fontSize: 10.sp, color: Colors.grey, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoBox(BuildContext context, {required String title, required String content}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.black.withValues(alpha:0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.font16BlackBold),
          vGap(8),
          Text(content, style: AppTextStyles.font14grayRegular),
        ],
      ),
    );
  }

  Widget _buildSpecificationsBox(BuildContext context) {
    if (product.specifications == null || product.specifications!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.black.withValues(alpha:0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(S.of(context).specifications, style: AppTextStyles.font16BlackBold),
          vGap(12),
          ...product.specifications!.entries.map((entry) => Padding(
            padding: EdgeInsets.only(bottom: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(entry.key, style: AppTextStyles.font14grayRegular),
                Text(entry.value, style: AppTextStyles.font14BlackRegular.copyWith(fontWeight: FontWeight.bold)),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildAddToCartButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48.h,
      child: ElevatedButton.icon(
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
              content: Text(S.of(context).add_to_cart),
              backgroundColor: AppColors.emerald,
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
        icon: Icon(Icons.shopping_cart_outlined, size: 18.sp),
        label: Text(S.of(context).add_to_cart, style: AppTextStyles.font16WhiteBold),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.blue,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
          elevation: 0,
        ),
      ),
    );
  }

  Widget _buildReviewsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.star_outline, color: Colors.orange, size: 24.sp),
            hGap(8),
            Text(S.of(context).reviews, style: AppTextStyles.font20BlackRegular.copyWith(fontWeight: FontWeight.bold)),
          ],
        ),
        vGap(16),
        Row(
          children: [
            Row(
              children: List.generate(5, (index) => Icon(Icons.star_border, color: Colors.grey.shade300, size: 16.sp)),
            ),
            hGap(8),
            Text("0.0 (0 reviews)", style: AppTextStyles.font14grayRegular),
          ],
        ),
        vGap(16),
        SizedBox(
          height: 32.h,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.blue,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
              elevation: 0,
              padding: EdgeInsets.symmetric(horizontal: 12.w),
            ),
            child: Text(S.of(context).addYourReview, style: TextStyle(fontSize: 10.sp, color: Colors.white)),
          ),
        ),
      ],
    );
  }

  Widget _buildAddReviewForm(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.black.withValues(alpha:0.05)),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha:0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(S.of(context).addYourReview, style: AppTextStyles.font16BlackBold),
          vGap(12),
          Row(
            children: List.generate(
              5,
              (index) => Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: Icon(Icons.star_outline, color: Colors.orange, size: 24.sp),
              ),
            ),
          ),
          vGap(16),
          TextField(
            maxLines: 4,
            decoration: InputDecoration(
              hintText: S.of(context).reviewHint,
              hintStyle: TextStyle(color: Colors.grey.shade300, fontSize: 13.sp),
              filled: true,
              fillColor: const Color(0xFFFBFBFB),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: Colors.black.withValues(alpha:0.1)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: Colors.black.withValues(alpha:0.1)),
              ),
            ),
          ),
          vGap(16),
          SizedBox(
            height: 36.h,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.blue,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
                elevation: 0,
              ),
              child: Text(S.of(context).submit, style: TextStyle(fontSize: 12.sp, color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
