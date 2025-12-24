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
import '../../manager/seller/seller_cubit.dart';
import '../widgets/product_model.dart';

class SellerDetailsView extends StatelessWidget {
  final int sellerId;
  const SellerDetailsView({super.key, required this.sellerId});

  static const String routeName = '/seller_details';

  @override
  Widget build(BuildContext context) {
    // We assume HomeCubit is available in context as it's provided in MarketplaceHome or main.dart
    final homeCubit = context.read<HomeCubit>();
    
    return BlocProvider(
      create: (context) => SellerCubit(
        allMarketProducts: homeCubit.products,
        allMarketCategories: homeCubit.categories,
        allMarketSellers: homeCubit.sellers,
      )..fetchSellerDetails(sellerId),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => context.pop(),
          ),
          title: Text(
            S.of(context).sellerDetails,
            style: AppTextStyles.font16BlackBold,
          ),
        ),
        body: BlocBuilder<SellerCubit, SellerState>(
          builder: (context, state) {
            if (state is SellerLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is SellerLoaded) {
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSellerHeader(context, state.seller, state.products.length),
                    vGap(20),
                    _buildCategoryFilter(context, state),
                    vGap(24),
                    _buildProductsSection(context, state),
                    vGap(32),
                  ],
                ),
              );
            } else if (state is SellerError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildSellerHeader(BuildContext context, MarketSeller seller, int productCount) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(16.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [seller.baseColor, seller.baseColor.withValues(alpha:0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: seller.baseColor.withValues(alpha:0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(Icons.store, color: Colors.white, size: 32.sp),
              ),
              hGap(16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      seller.name,
                      style: AppTextStyles.font20BlackRegular.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    vGap(4),
                    Row(
                      children: [
                        Icon(Icons.inventory_2_outlined, color: Colors.white70, size: 12.sp),
                        hGap(4),
                        Text(
                          S.of(context).productsCount(productCount),
                          style: TextStyle(color: Colors.white70, fontSize: 10.sp),
                        ),
                        hGap(12),
                        Icon(Icons.star, color: Colors.orangeAccent, size: 12.sp),
                        hGap(4),
                        Text(
                          "${seller.rating} (${seller.reviewCount} ${S.of(context).reviews})",
                          style: TextStyle(color: Colors.white70, fontSize: 10.sp),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha:0.2),
                borderRadius: BorderRadius.circular(6.r),
                border: Border.all(color: Colors.white30),
              ),
              child: Text(
                S.of(context).verifiedSeller,
                style: TextStyle(color: Colors.white, fontSize: 8.sp, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter(BuildContext context, SellerLoaded state) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.black.withValues(alpha:0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).browseByCategory,
            style: AppTextStyles.font16BlackBold,
          ),
          vGap(16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildCategoryChip(
                  context: context,
                  category: null,
                  isSelected: state.selectedCategory == null,
                  count: state.products.length,
                ),
                ...state.categories.map((cat) => _buildCategoryChip(
                  context: context,
                  category: cat,
                  isSelected: state.selectedCategory?.id == cat.id,
                  count: state.products.where((p) => p.categoryId == cat.id).length,
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip({
    required BuildContext context,
    required MarketCategory? category,
    required bool isSelected,
    required int count,
  }) {
    return GestureDetector(
      onTap: () => context.read<SellerCubit>().filterByCategory(category),
      child: Container(
        margin: EdgeInsets.only(right: 12.w),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.blue.withValues(alpha:0.1) : const Color(0xFFFBFBFB),
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: isSelected ? AppColors.blue : Colors.black.withValues(alpha:0.05),
          ),
        ),
        child: Row(
          children: [
            if (category != null) ...[
              Icon(
                category.icon,
                size: 14.sp,
                color: isSelected ? AppColors.blue : Colors.black54,
              ),
              hGap(8),
            ],
            Text(
              category?.name ?? S.of(context).all,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? AppColors.blue : Colors.black87,
              ),
            ),
            hGap(6),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.blue : Colors.grey.withValues(alpha:0.2),
                borderRadius: BorderRadius.circular(4.r),
              ),
              child: Text(
                count.toString(),
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black54,
                  fontSize: 8.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductsSection(BuildContext context, SellerLoaded state) {
    final filteredProducts = state.selectedCategory == null 
        ? state.products 
        : state.products.where((p) => p.categoryId == state.selectedCategory!.id).toList();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).allProducts,
                    style: AppTextStyles.font16BlackBold.copyWith(fontSize: 18.sp),
                  ),
                  Text(
                    S.of(context).productsAvailable(filteredProducts.length),
                    style: TextStyle(color: Colors.grey, fontSize: 10.sp),
                  ),
                ],
              ),
              Row(
                children: [
                  _buildSortChip(context, S.of(context).newest, true),
                  hGap(8),
                  _buildSortChip(context, S.of(context).bestSelling, false),
                ],
              ),
            ],
          ),
          vGap(20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredProducts.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16.h,
              crossAxisSpacing: 16.w,
              childAspectRatio: 0.44, // Adjusted for ProductCard
            ),
            itemBuilder: (context, index) {
              return ProductCard(product: filteredProducts[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSortChip(BuildContext context, String label, bool isSelected) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.white60,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: isSelected ? AppColors.blue : Colors.black12),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? AppColors.blue : Colors.black54,
          fontSize: 10.sp,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
