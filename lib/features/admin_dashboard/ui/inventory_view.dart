import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../generated/l10n.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/helpers/spacing.dart';
import 'admin_layout.dart';

class InventoryView extends StatelessWidget {
  static const String routeName = '/admin_inventory';

  const InventoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return AdminLayout(
      title: S.of(context).inventory,
      currentRoute: 'inventory',
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatsCards(context),
            vGap(24),
            _buildInventoryTable(context),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsCards(BuildContext context) {
    final s = S.of(context);
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            title: s.totalProducts,
            value: '2',
          ),
        ),
        hGap(16),
        Expanded(
          child: _buildStatCard(
            title: s.inventoryValue,
            value: 'EG8,293.00',
            valueColor: Colors.green,
          ),
        ),
        hGap(16),
        Expanded(
          child: _buildStatCard(
            title: s.lowStock,
            value: '1',
            valueColor: Colors.red,
            showWarning: true,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    Color? valueColor,
    bool showWarning = false,
  }) {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: showWarning ? const Color(0xffFFF5F5) : Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: showWarning ? Colors.red.withValues(alpha:0.3) : Colors.black.withValues(alpha:0.05),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (showWarning) ...[
                const Icon(Icons.warning_amber_rounded, color: Colors.red, size: 18),
                hGap(8),
              ],
              Text(
                title,
                style: AppTextStyles.font14grayRegular.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          vGap(12),
          Text(
            value,
            style: AppTextStyles.font25WhiteRegular.copyWith(
              color: valueColor ?? Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInventoryTable(BuildContext context) {
    final s = S.of(context);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.black.withValues(alpha:0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(24.w),
            child: Text(
              s.inventoryDetails,
              style: AppTextStyles.font16BlackBold,
            ),
          ),
          const Divider(height: 1),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columnSpacing: 40.w,
              horizontalMargin: 24.w,
              columns: [
                DataColumn(label: Text(s.products)),
                DataColumn(label: Text(s.category)),
                DataColumn(label: Text(s.price)),
                DataColumn(label: Text(s.stock)),
                DataColumn(label: Text(s.specifications)),
                DataColumn(label: Text(s.total)),
                DataColumn(label: Text(s.status)),
              ],
              rows: [
                _buildDataRow(
                  productName: 'Dell XPS 15 Laptop',
                  brand: 'Dell',
                  price: 'EG1,299.00',
                  stock: '5',
                  condition: 'New',
                  value: 'EG6,495.00',
                  status: 'Good',
                  statusColor: Colors.green,
                ),
                _buildDataRow(
                  productName: 'MacBook Air M2 (Used)',
                  brand: 'Apple',
                  price: 'EG899.00',
                  stock: '2',
                  isLowStock: true,
                  condition: 'Used',
                  value: 'EG1,798.00',
                  status: 'Low',
                  statusColor: Colors.red,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  DataRow _buildDataRow({
    required String productName,
    required String brand,
    required String price,
    required String stock,
    required String condition,
    required String value,
    required String status,
    required Color statusColor,
    bool isLowStock = false,
  }) {
    return DataRow(
      cells: [
        DataCell(Text(productName, style: AppTextStyles.font16BlackBold)),
        DataCell(Text(brand)),
        DataCell(Text(price)),
        DataCell(
          Row(
            children: [
              Text(stock, style: TextStyle(color: isLowStock ? Colors.red : Colors.black, fontWeight: FontWeight.bold)),
              if (isLowStock) ...[
                hGap(4),
                const Icon(Icons.warning_amber_rounded, color: Colors.red, size: 14),
              ],
            ],
          ),
        ),
        DataCell(_buildStatusBadge(condition, condition == 'New' ? Colors.green : Colors.blue)),
        DataCell(Text(value)),
        DataCell(_buildStatusBadge(status, statusColor, isStatus: true)),
      ],
    );
  }

  Widget _buildStatusBadge(String text, Color color, {bool isStatus = false}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: isStatus ? color : color.withValues(alpha:0.1),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isStatus ? Colors.white : color,
          fontSize: 12.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
