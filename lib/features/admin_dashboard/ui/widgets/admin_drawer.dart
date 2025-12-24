import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class AdminDrawer extends StatelessWidget {
  final String currentRoute;

  const AdminDrawer({
    super.key,
    required this.currentRoute,
  });

  void _navigateTo(BuildContext context, String routeName) {
    if (currentRoute == routeName) {
      Navigator.pop(context);
    } else {
      Navigator.pop(context);
      switch (routeName) {
        case 'dashboard':
          context.go('/admin_dashboard');
          break;
        case 'inventory':
          context.go('/admin_inventory');
          break;
        case 'notifications':
          context.go('/admin_notifications');
          break;
        case 'earnings':
          context.go('/admin_finance');
          break;

        case 'categories':
          context.go('/admin_categories');
          break;

        case 'orders':
          context.go('/admin_orders');
          break;

        case 'settings':
          context.go('/admin_settings');
          break;
        case 'products':
          context.go('/admin_products');
          break;
        case 'reports':
          context.go('/admin_reports');
          break;
        // Add more routes as needed
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Drawer(
      backgroundColor: Colors.white,
      elevation: 0,
      child: Column(
        children: [
          DrawerHeader(
            child: Center(
              child: Text(s.adminPanel, style: AppTextStyles.font20BlackRegular),
            ),
          ),
          _DrawerItem(
            icon: Icons.dashboard_outlined,
            title: s.dashboard,
            isActive: currentRoute == 'dashboard',
            onTap: () => _navigateTo(context, 'admin_dashboard'),
          ),
          _DrawerItem(
            icon: Icons.category_outlined,
            title: s.categories,
            isActive: currentRoute == 'categories',
            onTap: () => _navigateTo(context, 'categories'),
          ),
          _DrawerItem(
            icon: Icons.storefront_outlined,
            title: s.products,
            isActive: currentRoute == 'products',
            onTap: () => _navigateTo(context, 'products'),
          ),
          _DrawerItem(
            icon: Icons.shopping_cart_outlined,
            title: s.orders,
            isActive: currentRoute == 'orders',
            onTap: () => _navigateTo(context, 'orders'),
          ),
          _DrawerItem(
            icon: Icons.inventory_2_outlined,
            title: s.inventory,
            isActive: currentRoute == 'inventory',
            onTap: () => _navigateTo(context, 'inventory'),
          ),
          _DrawerItem(
            icon: Icons.attach_money_outlined,
            title: s.earnings,
            isActive: currentRoute == 'earnings',
            onTap: () => _navigateTo(context, 'earnings'),
          ),
          _DrawerItem(
            icon: Icons.notifications_none_outlined,
            title: s.notifications,
            isActive: currentRoute == 'notifications',
            onTap: () => _navigateTo(context, 'notifications'),
          ),
          _DrawerItem(
            icon: Icons.bar_chart_outlined,
            title: s.reports,
            isActive: currentRoute == 'reports',
            onTap: () => _navigateTo(context, 'reports'),
          ),
          _DrawerItem(
            icon: Icons.settings_outlined,
            title: s.settings,
            isActive: currentRoute == 'settings',
            onTap: () => _navigateTo(context, 'settings'),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
        decoration: BoxDecoration(
          color: isActive ? AppColors.teal.withValues(alpha:0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(10.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Row(
          children: [
            Icon(
              icon,
              color: isActive ? AppColors.teal : AppColors.grey,
              size: 22.sp,
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Text(
                title,
                style: isActive
                    ? AppTextStyles.font16BlackBold.copyWith(color: AppColors.teal)
                    : AppTextStyles.font16BlackBold.copyWith(color: AppColors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
