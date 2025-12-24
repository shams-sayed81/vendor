import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class SellerDrawer extends StatelessWidget {
  final String currentRoute;

  const SellerDrawer({
    super.key,
    required this.currentRoute,
  });

  void _navigateTo(BuildContext context, String routeName) {
    if (currentRoute == routeName) {
      Navigator.pop(context);
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      elevation: 0,
      child: Column(
        children: [
           DrawerHeader(
              child: Center(
                child: Text('Seller Dashboard', style: AppTextStyles.font20BlackRegular),
              ),
            ),
           _DrawerItem(
            icon: Icons.dashboard_outlined,
            title: 'Dashboard',
            isActive: currentRoute == 'dashboard',
            onTap: () => _navigateTo(context, 'dashboard'),
          ),
          _DrawerItem(
            icon: Icons.inventory_2_outlined,
            title: 'My Products',
            isActive: currentRoute == 'products',
            onTap: () => _navigateTo(context, 'products'),
          ),
          _DrawerItem(
            icon: Icons.shopping_cart_outlined,
            title: 'My Orders',
            isActive: currentRoute == 'orders',
            onTap: () => _navigateTo(context, 'orders'),
          ),
           _DrawerItem(
            icon: Icons.monetization_on_outlined,
            title: 'My Earnings',
            isActive: currentRoute == 'earnings',
            onTap: () => _navigateTo(context, 'earnings'),
          ),
          _DrawerItem(
            icon: Icons.settings_outlined,
            title: 'Settings',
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
