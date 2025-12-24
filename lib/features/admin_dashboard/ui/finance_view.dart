import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/helpers/spacing.dart';
import 'admin_layout.dart';

class FinanceView extends StatelessWidget {
  static const String routeName = '/admin_finance';

  const FinanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return AdminLayout(
      title: 'Earnings',
      currentRoute: 'earnings',
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatsCards(),
            vGap(24),
            Text('Payout History', style: AppTextStyles.font16BlackBold),
            vGap(16),
            _buildPayoutHistoryItem(
              date: '2026-01-15',
              amount: 'EG9,500.00',
              ordersCount: '2 orders',
              status: 'Processed',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsCards() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            title: 'Total Sales',
            value: 'EG15,000.00',
            icon: Icons.show_chart,
          ),
        ),
        hGap(16),
        Expanded(
          child: _buildStatCard(
            title: 'Platform Fee (5%)',
            value: 'EG750.00',
            valueColor: Colors.red,
            icon: Icons.account_balance_wallet_outlined,
          ),
        ),
        hGap(16),
        Expanded(
          child: _buildStatCard(
            title: 'Net Payout',
            value: 'EG14,250.00',
            valueColor: Colors.green,
            icon: Icons.check_circle_outline,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    Color? valueColor,
  }) {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.black.withValues(alpha:0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.black54, size: 18),
              hGap(8),
              Text(
                title,
                style: AppTextStyles.font14grayRegular.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          vGap(12),
          Text(
            value,
            style: AppTextStyles.font20BlackRegular.copyWith(
              color: valueColor ?? Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPayoutHistoryItem({
    required String date,
    required String amount,
    required String ordersCount,
    required String status,
  }) {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.black.withValues(alpha:0.05)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(date, style: AppTextStyles.font14grayRegular.copyWith(fontWeight: FontWeight.w600, color: Colors.black)),
                  vGap(4),
                  Row(
                    children: [
                      Text('Status: ', style: AppTextStyles.font14grayRegular),
                      Text(status, style: AppTextStyles.font14grayRegular.copyWith(color: Colors.green, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(amount, style: AppTextStyles.font16BlackBold.copyWith(color: Colors.green)),
                  vGap(4),
                  Text(ordersCount, style: AppTextStyles.font14grayRegular),
                ],
              ),
            ],
          ),
          vGap(16),
          const Divider(height: 1),
        ],
      ),
    );
  }
}
