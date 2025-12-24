import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/helpers/spacing.dart';
import 'admin_layout.dart';

class NotificationsView extends StatelessWidget {
  static const String routeName = '/admin_notifications';

  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return AdminLayout(
      title: 'Notifications',
      currentRoute: 'notifications',
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    '1 unread',
                    style: AppTextStyles.font14WhiteRegular.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            vGap(24),
            _buildNotificationItem(
              title: 'New joint order received',
              time: '1/23/2026, 12:00:00 PM',
              details: 'Order #order-joint-1',
              icon: Icons.person_outline,
              iconColor: Colors.blue,
              isUnread: true,
            ),
            vGap(16),
            _buildNotificationItem(
              title: 'New joint order received',
              time: '4/7/2026, 3:00:28 PM',
              details: 'Order #order-joint-1',
              icon: Icons.person_outline,
              iconColor: Colors.blue,
              isUnread: true,
            ),
            vGap(16),
            _buildNotificationItem(
              title: 'Warning: Low stock for some products',
              time: '4/7/2026',
              icon: Icons.inventory_2_outlined,
              iconColor: Colors.orange,
              isUnread: false,
            ),
            vGap(16),
            _buildNotificationItem(
              title: 'Order delivered successfully',
              time: '4/7/2026',
              details: 'Order #order-2',
              icon: Icons.check_circle_outline,
              iconColor: Colors.green,
              isUnread: false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationItem({
    required String title,
    required String time,
    String? details,
    required IconData icon,
    required Color iconColor,
    required bool isUnread,
  }) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: isUnread ? Colors.blue.withValues(alpha:0.05) : Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isUnread ? Colors.blue.withValues(alpha:0.1) : Colors.black.withValues(alpha:0.05),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha:0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(icon, color: iconColor),
          ),
          hGap(20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.font16BlackBold),
                vGap(4),
                Text(time, style: AppTextStyles.font14grayRegular),
                if (details != null) ...[
                  vGap(12),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(color: Colors.black.withValues(alpha:0.1)),
                    ),
                    child: Text(
                      details,
                      style: AppTextStyles.font14grayRegular.copyWith(fontWeight: FontWeight.w600, color: Colors.black),
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (isUnread) ...[
            hGap(16),
            Row(
              children: [
                const Icon(Icons.check, size: 16, color: Colors.black54),
                hGap(4),
                Text('Mark Read', style: AppTextStyles.font14BlackRegular),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
