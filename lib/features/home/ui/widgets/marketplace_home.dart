import 'package:ebook/core/cubit/language/language_cubit.dart';
import 'package:ebook/features/home/ui/widgets/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helpers/spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';
import '../../../cart/ui/views/cart_view.dart';
import '../../manager/home_cubit.dart';
import '../../manager/home_state.dart';
import '../views/favorites_view.dart';
import '../views/seller_details_view.dart';
import 'package:go_router/go_router.dart';

class MarketplaceHome extends StatelessWidget {
  const MarketplaceHome({super.key});
  static const String routeName = '/market';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..getHomeData(),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading || state is HomeInitial) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is HomeLoaded) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildNavbar(context),
                  _buildHeroBanner(context, state),
                  vGap(24),

                  _buildBrowseByCategory(context, state),
                  vGap(24),

                  _buildProductsSection(context, state),
                  vGap(24),

                  _buildFeaturedSellers(context, state),
                  vGap(32),
                ],
              ),
            );
          } else if (state is HomeError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  // ================= NAVBAR =================
  Widget _buildNavbar(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      color: Colors.white,
      child: Row(
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(4.w),
                decoration: const BoxDecoration(
                  color: Color(0xFF00BFA5),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.store, color: Colors.white, size: 20.sp),
              ),
              hGap(8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('MarketQuad',
                      style: AppTextStyles.font16BlackBold),
                  Text('Premium Marketplace',
                      style: AppTextStyles.font14grayRegular
                          .copyWith(fontSize: 8.sp)),
                ],
              ),
            ],
          ),
          const Spacer(),
        IconButton(
          onPressed: () {
            context.push(FavoritesView.routeName);
          },
          icon: Icon(Icons.favorite, color: AppColors.pink),
        ),

          IconButton(
            onPressed: () {
              context.push(CartView.routeName);
            },
            icon: const Icon(Icons.shopping_cart_outlined),
          ),
          IconButton(
            onPressed: () {
              context.read<LanguageCubit>().toggleLanguage() ;
            },
            icon: const Icon(Icons.language),
          )
        ],
      ),
    );
  }

  Widget _buildBrowseByCategory(BuildContext context, HomeLoaded state) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).browseByCategory,
            style: AppTextStyles.font20BlackRegular
                .copyWith(fontWeight: FontWeight.bold),
          ),
          vGap(16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: state.categories
                  .map((cat) => _buildCategoryCard(context, cat))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(
      BuildContext context, MarketCategory category) {
    final cubit = context.watch<HomeCubit>();
    final isSelected = cubit.selectedCategory?.id == category.id;

    return GestureDetector(
      onTap: () => cubit.selectCategory(category),
      child: Container(
        width: 150.w,
        margin: EdgeInsets.only(right: 12.w),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color:
          isSelected ? Colors.blue.withValues(alpha: 0.1) : Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.black12,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              category.icon,
              color: isSelected ? Colors.blue : Colors.black54,
            ),
            vGap(8),
            Text(
              category.name,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.blue : Colors.black,
              ),
            ),
            Text(
              S.of(context).productsCount(cubit.getCategoryCount(category.id)),
              style: const TextStyle(fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductsSection(
      BuildContext context, HomeLoaded state) {
    final cubit = context.watch<HomeCubit>();
    final products = cubit.filteredProducts;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).products,
            style:
            const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          vGap(16),

          if (products.isEmpty)
            Center(child: Text(S.of(context).noProductsFound)),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.4,
            ),
            itemBuilder: (context, index) {
              final p = products[index];

              return ProductCard(
                product: p,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedSellers(
      BuildContext context, HomeLoaded state) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).featuredSellers,
            style: AppTextStyles.font20BlackRegular
                .copyWith(fontWeight: FontWeight.bold),
          ),
          vGap(16),
          ...state.sellers
              .map((seller) => _buildSellerCard(context, seller)),
        ],
      ),
    );
  }

  Widget _buildSellerCard(
      BuildContext context, MarketSeller seller) {
    final cubit = context.watch<HomeCubit>();

    return GestureDetector(
        onTap: () {
          context.push(SellerDetailsView.routeName, extra: seller.id);
        },
        child: Container(
          margin: EdgeInsets.only(bottom: 12.h),
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: Colors.black12),
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: seller.baseColor,
                child: const Icon(Icons.store, color: Colors.white),
              ),
              hGap(12),
              Expanded(child: Text(seller.name)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                      S.of(context).productsCount(cubit.getSellerProductCount(seller.id))),
                  Text(
                      cubit.getSellerRating(seller.id)
                          .toStringAsFixed(1)),
                ],
              ),
            ],
          ),
        )
    );
  }

  // ================= HERO BANNER =================

  Widget _buildHeroBanner(BuildContext context, HomeLoaded state) {
    final s = S.of(context);

    return SizedBox(
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(color: AppColors.teal, width: 2),
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // New Arrivals Tag
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.blue.shade100),
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.auto_awesome,
                          color: Colors.blue.shade300,
                          size: 10.sp,
                        ),
                        hGap(4),
                        Text(
                          s.newArrivals,
                          style: TextStyle(
                            color: Colors.blue.shade300,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  vGap(16),

                  // Title
                  RichText(
                    text: TextSpan(
                      style: AppTextStyles.font25BlackRegular.copyWith(
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                      children: [
                        const TextSpan(text: "Premium\n"),
                        TextSpan(
                          text: "Marketplace",
                          style: TextStyle(color: AppColors.teal),
                        ),
                      ],
                    ),
                  ),

                  vGap(12),

                  // Subtitle
                  Text(
                    s.shopTopSellers,
                    style: AppTextStyles.font14grayRegular.copyWith(
                      fontSize: 12.sp,
                    ),
                  ),

                  vGap(24),

                  // Buttons
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.teal,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.w,
                            vertical: 12.h,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          s.startShopping,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      hGap(12),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.grey.shade300),
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.w,
                            vertical: 12.h,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        ),
                        child: Text(
                          s.exploreMore,
                          style: const TextStyle(
                            color: Colors.blueGrey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Container(
              padding: EdgeInsets.all(24.w),
              color: const Color(0xFFF8FAFC),
              child: Center(
                child: GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 16.w,
                  mainAxisSpacing: 16.h,
                  childAspectRatio: 1.6,
                  children: [
                    _buildHeroStatCard(
                      icon: Icons.inventory_2,
                      iconColor: Colors.blue,
                      value: state.products.length.toString(),
                      label: s.products,
                    ),
                    _buildHeroStatCard(
                      icon: Icons.verified_user_outlined,
                      iconColor: const Color(0xFF00BFA5),
                      value: state.sellers.length.toString(),
                      label: s.trustedSellers,
                    ),
                    _buildHeroStatCard(
                      icon: Icons.stars,
                      iconColor: Colors.orange,
                      value: "4.8",
                      label: s.rating,
                    ),
                    _buildHeroStatCard(
                      icon: Icons.trending_up,
                      iconColor: Colors.purpleAccent,
                      value: state.categories.length.toString(),
                      label: s.categories,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildHeroStatCard({
    required IconData icon,
    required Color iconColor,
    required String value,
    required String label,
  }) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: EdgeInsets.all(6.w),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 16.sp),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: AppTextStyles.font16BlackBold.copyWith(height: 1),
              ),
              Text(
                label,
                style: AppTextStyles.font14grayRegular.copyWith(
                  fontSize: 10.sp,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}