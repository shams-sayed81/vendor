import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';
import '../data/models/super_admin_models.dart';
import '../data/repos/super_admin_repo.dart';
import '../logic/sellers_cubit.dart';
import 'super_admin_layout.dart';

class SellerManagementView extends StatelessWidget {
  static const String routeName = '/super_admin_sellers';

  const SellerManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SellersCubit(SuperAdminRepository())..getSellers(),
      child: SuperAdminLayout(
        title: S.of(context).sellerManagement,
        currentRoute: routeName,
        body: BlocBuilder<SellersCubit, SellersState>(
          builder: (context, state) {
            if (state is SellersLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is SellersLoaded) {
              return SingleChildScrollView(
                padding: EdgeInsets.all(20.w),
                child: Column(
                  children: [
                    _buildHeader(context),
                    vGap(24),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        return Wrap(
                          spacing: 20.w,
                          runSpacing: 20.h,
                          children: state.sellers.map((seller) => _buildSellerCard(context, constraints.maxWidth, seller)).toList(),
                        );
                      },
                    ),
                  ],
                ),
              );
            } else if (state is SellersEmpty) {
              return Center(child: Text(S.of(context).noProductsFound)); // Reusing existing key or could add noSellersFound
            } else if (state is SellersError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(S.of(context).sellerManagement, style: AppTextStyles.font16BlackBold),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.add, size: 18),
          label: Text(S.of(context).addSeller),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.blue,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
          ),
        ),
      ],
    );
  }

  Widget _buildSellerCard(BuildContext context, double maxWidth, SellerModel seller) {
    final cardWidth = maxWidth > 800 ? (maxWidth - 20.w) / 2 : maxWidth;
    return Container(
      width: cardWidth,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.black.withValues(alpha: 0.1)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50.w,
                height: 50.w,
                decoration: const BoxDecoration(color: Color(0xFF00A6E6), shape: BoxShape.circle),
                child: const Icon(Icons.store, color: Colors.white),
              ),
              hGap(16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(seller.name, style: AppTextStyles.font16BlackBold),
                    Text(seller.email, style: AppTextStyles.font14grayRegular.copyWith(fontSize: 12.sp)),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: (seller.isActive ? Colors.green : Colors.red).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(seller.isActive ? S.of(context).active : S.of(context).suspended,
                    style: TextStyle(color: seller.isActive ? Colors.green : Colors.red, fontSize: 10.sp, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          vGap(20),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(S.of(context).totalProducts, style: AppTextStyles.font14grayRegular.copyWith(fontSize: 12.sp)),
                    Text(seller.productsCount.toString(), style: AppTextStyles.font20BlackRegular.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(S.of(context).totalSales, style: AppTextStyles.font14grayRegular.copyWith(fontSize: 12.sp)),
                    Text(S.of(context).amountWithCurrency(seller.totalSales.toStringAsFixed(0)), style: AppTextStyles.font20BlackRegular.copyWith(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
          vGap(16),
          const Divider(),
          vGap(16),
          _buildRow(S.of(context).commissionRate, S.of(context).commissionRateValue(seller.commissionRate.toStringAsFixed(0)), Colors.black54),
          vGap(8),
          _buildRow(S.of(context).platformFee, S.of(context).amountWithCurrency(seller.platformFee.toStringAsFixed(0)), Colors.green),
          vGap(8),
          _buildRow(S.of(context).netPayout, S.of(context).amountWithCurrency(seller.netPayout.toStringAsFixed(0)), AppColors.blue),
          vGap(20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.edit, size: 16),
                  label: Text(S.of(context).edit),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    side: const BorderSide(color: Colors.black26),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                  ),
                ),
              ),
              hGap(12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.attach_money, size: 16),
                  label: Text(S.of(context).payouts),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    side: const BorderSide(color: Colors.black26),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, Color valueColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.font14grayRegular.copyWith(fontSize: 12.sp)),
        Text(value, style: AppTextStyles.font14BlackRegular.copyWith(fontWeight: FontWeight.bold, color: valueColor)),
      ],
    );
  }
}
