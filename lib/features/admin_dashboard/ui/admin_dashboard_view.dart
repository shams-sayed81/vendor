import 'package:ebook/features/admin_dashboard/ui/admin_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../generated/l10n.dart';
import '../logic/admin_cubit.dart';

class AdminDashboardView extends StatelessWidget {
  static const String routeName = '/admin-dashboard';
  const AdminDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AdminCubit()..getDashboardData(),
      child:AdminLayout(body: BlocBuilder<AdminCubit, AdminState>(
        builder: (context, state) {
          if (state is AdminLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is AdminLoaded) {
            return SingleChildScrollView(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(context, state.totalRevenue),
                    vGap(24),
                    _buildStatsGrid(context, state),
                    vGap(24),
                    _buildRecentActivity(context, state),
                  ],
                ),
              );
          } else if (state is AdminError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ), currentRoute: 'dashboard', title: 'Admin Dashboard'),
    );
  }

  Widget _buildHeader(BuildContext context, double revenue) {
    final s = S.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              s.welcomeBack,
              style: AppTextStyles.font14grayRegular,
            ),
            Text(
              s.adminPanel,
              style: AppTextStyles.font16BlackBold,
            ),
          ],
        ),
        Container(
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                s.totalPlatformRevenue,
                style: AppTextStyles.font14grayRegular,
              ),
              Text(
                'EGP ${revenue.toStringAsFixed(0)}',
                style: AppTextStyles.font16BlackBold.copyWith(color: AppColors.teal),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatsGrid(BuildContext context, AdminLoaded state) {
    final s = S.of(context);
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16.w,
      mainAxisSpacing: 16.h,
      childAspectRatio: 1.4,
      children: [
        _StatCard(
          icon: Icons.people_alt_outlined,
          title: s.totalUsers,
          value: state.totalUsers.toString(),
          color: Colors.blue,
        ),
        _StatCard(
          icon: Icons.storefront_outlined,
          title: s.totalSellers,
          value: state.totalSellers.toString(),
          color: Colors.orange,
        ),
        _StatCard(
          icon: Icons.shopping_bag_outlined,
          title: s.totalSales,
          value: state.totalOrders.toString(),
          color: Colors.green,
        ),
        _StatCard(
          icon: Icons.report_problem_outlined,
          title: s.reportsIssues,
          value: state.reports.toString(),
          color: Colors.red,
        ),
      ],
    );
  }

  Widget _buildRecentActivity(BuildContext context, AdminLoaded state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).recentActivity,
          style: AppTextStyles.font16BlackBold,
        ),
        vGap(16),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: state.recentOrders.length,
          separatorBuilder: (context, index) => vGap(12),
          itemBuilder: (context, index) {
            final order = state.recentOrders[index];
            return Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha:0.03),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      color: AppColors.teal.withValues(alpha:0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.shopping_cart_outlined, color: AppColors.teal, size: 20.sp),
                  ),
                  hGap(16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(order.id, style: AppTextStyles.font16BlackBold),
                        Text(
                          '${order.date.day}/${order.date.month}/${order.date.year}',
                          style: AppTextStyles.font14grayRegular,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('EGP ${order.totalPrice}', style: AppTextStyles.font16BlackBold),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: _getStatusColor(order.status).withValues(alpha:0.1),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Text(
                          order.status == 'delivered' ? S.of(context).delivered :
                          order.status == 'pending' ? S.of(context).pending :
                          order.status == 'cancelled' ? S.of(context).canceled :
                          order.status,
                          style: AppTextStyles.font14grayRegular.copyWith(
                            color: _getStatusColor(order.status),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'delivered':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: color.withValues(alpha:0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(icon, color: color, size: 20.sp),
          ),
          const Spacer(),
          Text(
            title,
            style: AppTextStyles.font14grayRegular,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            value,
            style: AppTextStyles.font16BlackBold,
          ),
        ],
      ),
    );
  }
}
