import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../generated/l10n.dart';

import '../../data/repos/super_admin_repo.dart';
import '../../logic/super_admin_cubit.dart';
import '../finance_payouts_view.dart';
import '../super_admin_dashboard_view.dart';
import '../seller_management_view.dart';
import '../all_orders_view.dart';

class SuperAdminDrawer extends StatelessWidget {
  final String currentRoute;

  const SuperAdminDrawer({
    super.key,
    required this.currentRoute,
  });

  void _navigateTo(BuildContext context, String routeName) {
    if (currentRoute == routeName) {
      Navigator.pop(context);
    } else {
      Navigator.pop(context);
      context.go(routeName);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 280.w,
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF131921), // Dark sidebar color from image
        ),
        child: Column(
          children: [
            _buildHeader(context),
            vGap(20),
            _SidebarItem(
              icon: Icons.grid_view,
              title: S.of(context).dashboard,
              isActive: currentRoute == SuperAdminDashboardView.routeName,
              onTap: () => _navigateTo(context, SuperAdminDashboardView.routeName),
            ),
            _SidebarItem(
              icon: Icons.people_outline,
              title: S.of(context).sellerManagement,
              isActive: currentRoute == SellerManagementView.routeName,
              onTap: () => _navigateTo(context, SellerManagementView.routeName),
            ),
            _SidebarItem(
              icon: Icons.shopping_bag_outlined,
              title: S.of(context).allOrders,
              isActive: currentRoute == AllOrdersView.routeName,
              onTap: () => _navigateTo(context, AllOrdersView.routeName),
            ),
            _SidebarItem(
              icon: Icons.monetization_on_outlined,
              title: S.of(context).financePayouts,
              isActive: currentRoute == FinancePayoutsView.routeName,
              onTap: () => _navigateTo(context, FinancePayoutsView.routeName),
            ),
            const Spacer(),
            BlocProvider(
              create: (context) => SuperAdminCubit(SuperAdminRepository())..getPlatformStats(),
              child: BlocBuilder<SuperAdminCubit, SuperAdminState>(
                builder: (context, state) {
                  if (state is SuperAdminLoaded) {
                    return _buildStatsSection(context, state);
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: ScreenUtil().statusBarHeight + 20.h, left: 20.w, right: 20.w),
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Colors.orange,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            const Icon(Icons.workspace_premium, color: Colors.white, size: 30),
            hGap(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).superAdminMode,
                    style: AppTextStyles.font14WhiteRegular.copyWith(fontWeight: FontWeight.bold, fontSize: 10.sp),
                  ),
                  Text(
                    S.of(context).fullAccess,
                    style: AppTextStyles.font16WhiteBold.copyWith(fontSize: 14.sp),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsSection(BuildContext context, SuperAdminLoaded state) {
    return Container(
      padding: EdgeInsets.all(20.w),
      margin: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.show_chart, color: Colors.green, size: 16),
              hGap(8),
              Text(
                S.of(context).platformStats,
                style: AppTextStyles.font14WhiteRegular.copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          vGap(16),
          _buildStatRow(S.of(context).totalRevenue, S.of(context).amountWithCurrency(state.stats.platformFees.toStringAsFixed(0))),
          vGap(12),
          Row(
            children: [
              Expanded(child: _buildStatRow(S.of(context).activeSellers, '3')), // Keep static if not in stats, or update stats
              hGap(12),
              Expanded(child: _buildStatRow(S.of(context).orders, state.stats.totalOrders.toString())),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.font14grayRegular.copyWith(fontSize: 10.sp, color: Colors.white60)),
        Text(value, style: AppTextStyles.font16WhiteBold.copyWith(fontSize: 14.sp)),
      ],
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.icon,
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          decoration: BoxDecoration(
            border: isActive ? const Border(right: BorderSide(color: Colors.orange, width: 4)) : null,
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: isActive ? Colors.orange : Colors.white60,
                size: 24.sp,
              ),
              hGap(16),
              Text(
                title,
                style: isActive
                    ? AppTextStyles.font16WhiteBold.copyWith(color: Colors.orange)
                    : AppTextStyles.font16WhiteRegular.copyWith(color: Colors.white60),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
