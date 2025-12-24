import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:ebook/features/home/manager/home_cubit.dart';
import 'package:ebook/features/home/manager/home_state.dart';
import 'package:ebook/features/home/manager/favorites/favorites_cubit.dart';
import 'package:ebook/features/home/ui/widgets/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../generated/l10n.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  static const String routeName = '/favorites';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => context.pop(),
        ),
        title: Text(
          S.of(context).myFavorites,
          style: AppTextStyles.font20BlackRegular.copyWith(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, favState) {
          final favoriteIds = favState.favoriteProductIds;

          if (favoriteIds.isEmpty) {
            return _buildEmptyState(context);
          }

          return BlocBuilder<HomeCubit, HomeState>(
            builder: (context, homeState) {
              if (homeState is HomeLoaded) {
                final favoriteProducts = homeState.products
                    .where((p) => favoriteIds.contains(p.id))
                    .toList();

                if (favoriteProducts.isEmpty) {
                   return _buildEmptyState(context);
                }

                return GridView.builder(
                  padding: EdgeInsets.all(16.w),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16.h,
                    crossAxisSpacing: 16.w,
                    childAspectRatio:.44, // Adjusted to fit ProductCard content
                  ),
                  itemCount: favoriteProducts.length,
                  itemBuilder: (context, index) {
                    return ProductCard(product: favoriteProducts[index]);
                  },
                );
              }

              return const Center(child: CircularProgressIndicator());
            },
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              color: AppColors.pink.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.favorite_border,
              size: 64.sp,
              color: AppColors.pink,
            ),
          ),
          vGap(24),
          Text(
            S.of(context).wishlistEmpty,
            style: AppTextStyles.font20BlackRegular.copyWith(fontWeight: FontWeight.bold),
          ),
          vGap(8),
          Text(
            S.of(context).wishlistEmptySubtitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.font14grayRegular,
          ),
          vGap(32),
          SizedBox(
            width: 200.w,
            child: ElevatedButton(
              onPressed: () => context.pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.pink,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 14.h),
              ),
              child: Text(S.of(context).startShopping),
            ),
          ),
        ],
      ),
    );
  }
}
