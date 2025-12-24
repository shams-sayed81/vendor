import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/order_model.dart';

class OrderDetailsView extends StatelessWidget {
  final OrderModel order;
  const OrderDetailsView({super.key, required this.order});

  static const String routeName = '/order_details';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => context.pop(),
        ),
        title: Text(
          "${S.of(context).orderDetailsPrefix}${order.id.split('-').last}",
          style: AppTextStyles.font16BlackBold.copyWith(fontSize: 18.sp),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: _getStatusHeaderBadge(context, order.status),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            _buildOrderStatusCard(context),
            vGap(20),
            _buildProductsCard(context),
            vGap(20),
            _buildOrderSummaryCard(context),
            vGap(20),
            _buildOrderInformationCard(context),
            vGap(32),
          ],
        ),
      ),
    );
  }

  Widget _getStatusHeaderBadge(BuildContext context, OrderStatus status) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.blue,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(
        "${_getStatusText(context, status)} ${S.of(context).orders} - ${_getDetailedStatusText(context, status)}",
        style: AppTextStyles.font14WhiteRegular.copyWith(fontSize: 10.sp, fontWeight: FontWeight.bold),
      ),
    );
  }

  String _getStatusText(BuildContext context, OrderStatus status) {
    switch (status) {
      case OrderStatus.newOrder: return S.of(context).newOrder;
      case OrderStatus.onTheWay: return S.of(context).inTransit;
      case OrderStatus.delivered: return S.of(context).delivered;
      case OrderStatus.canceled: return S.of(context).canceled;
      default: return S.of(context).pending;
    }
  }

  String _getDetailedStatusText(BuildContext context, OrderStatus status) {
    switch (status) {
      case OrderStatus.newOrder: return S.of(context).notStartedYet;
      case OrderStatus.delivered: return S.of(context).completed;
      default: return S.of(context).inProgress;
    }
  }

  Widget _buildOrderStatusCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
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
              Icon(Icons.track_changes, color: AppColors.blue, size: 20.sp),
              hGap(8),
              Text(S.of(context).orderStatus, style: AppTextStyles.font16BlackBold),
            ],
          ),
          vGap(24),
          _buildStatusStepper(context),
        ],
      ),
    );
  }

  Widget _buildStatusStepper(BuildContext context) {
    final List<Map<String, dynamic>> steps = [
      {'title': S.of(context).newOrder, 'icon': Icons.info_outline, 'status': OrderStatus.newOrder},
      {'title': S.of(context).preparing, 'icon': Icons.inventory_2_outlined, 'status': OrderStatus.preparing},
      {'title': S.of(context).ready, 'icon': Icons.check_circle_outline, 'status': OrderStatus.ready},
      {'title': S.of(context).onTheWay, 'icon': Icons.local_shipping_outlined, 'status': OrderStatus.onTheWay},
      {'title': S.of(context).delivered, 'icon': Icons.done_all, 'status': OrderStatus.delivered},
    ];

    int currentIdx = steps.indexWhere((s) => s['status'] == order.status);
    if (currentIdx == -1) currentIdx = 0;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(steps.length, (index) {
        final bool isCompleted = index <= currentIdx;
        return Expanded(
          child: Row(
            children: [
              Column(
                children: [
                   Container(
                    padding: EdgeInsets.all(4.w),
                    decoration: BoxDecoration(
                      color: isCompleted ? AppColors.blue : Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: isCompleted ? AppColors.blue : Colors.grey.shade300),
                    ),
                    child: Icon(
                      steps[index]['icon'],
                      size: 16.sp,
                      color: isCompleted ? Colors.white : Colors.grey.shade300,
                    ),
                  ),
                  vGap(8),
                  Text(
                    steps[index]['title'],
                    style: TextStyle(
                      fontSize: 8.sp,
                      fontWeight: isCompleted ? FontWeight.bold : FontWeight.normal,
                      color: isCompleted ? Colors.black : Colors.grey,
                    ),
                  ),
                ],
              ),
              if (index < steps.length - 1)
                Expanded(
                  child: Container(
                    height: 2,
                    margin: EdgeInsets.only(bottom: 24.h),
                    color: index < currentIdx ? AppColors.blue : Colors.grey.shade200,
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildProductsCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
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
              Icon(Icons.inventory_2_outlined, color: AppColors.blue, size: 20.sp),
              hGap(8),
              Text(S.of(context).products, style: AppTextStyles.font16BlackBold),
            ],
          ),
          vGap(16),
          ...order.items.map((item) => Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: Image.network(
                    item.productImage,
                    width: 60.w,
                    height: 60.w,
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => Container(color: Colors.grey.shade100),
                  ),
                ),
                hGap(16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.productName, style: AppTextStyles.font14BlackRegular.copyWith(fontWeight: FontWeight.bold)),
                      if (item.brand != null)
                         Text(item.brand!, style: TextStyle(color: Colors.grey, fontSize: 10.sp)),
                      if (item.seller != null)
                         Text("${S.of(context).sellerPrefix} ${item.seller}", style: TextStyle(color: Colors.grey, fontSize: 10.sp)),
                      Text("${S.of(context).quantityPrefix} ${item.quantity}", style: TextStyle(color: Colors.black, fontSize: 10.sp)),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text("EG${(item.price * item.quantity).toStringAsFixed(2)}", style: AppTextStyles.font14BlackRegular.copyWith(fontWeight: FontWeight.bold)),
                    Text("EG${item.price.toStringAsFixed(2)} ${S.of(context).each}", style: TextStyle(color: Colors.grey, fontSize: 8.sp)),
                  ],
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildOrderSummaryCard(BuildContext context) {
    final subtotal = order.totalPrice / 1.05; // Quick mock reverse math
    final platformFee = order.totalPrice - subtotal;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.black.withValues(alpha:0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(S.of(context).order_summary, style: AppTextStyles.font16BlackBold),
          vGap(16),
          _summaryRow("${S.of(context).subtotal}:", subtotal),
          vGap(12),
          _summaryRow("${S.of(context).platformFee}:", platformFee),
          vGap(12),
          const Divider(),
          vGap(12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(S.of(context).total, style: AppTextStyles.font16BlackBold),
              Text("EG${order.totalPrice.toStringAsFixed(2)}", style: AppTextStyles.font16BlackBold.copyWith(color: AppColors.blue)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, double value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.font14grayRegular.copyWith(fontSize: 12.sp)),
        Text("EG${value.toStringAsFixed(2)}", style: AppTextStyles.font14BlackRegular.copyWith(fontWeight: FontWeight.bold, fontSize: 12.sp)),
      ],
    );
  }

  Widget _buildOrderInformationCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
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
              Icon(Icons.inventory_2_outlined, color: AppColors.blue, size: 20.sp),
              hGap(8),
              Text(S.of(context).orderInformation, style: AppTextStyles.font16BlackBold),
            ],
          ),
          vGap(20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _infoColumn(S.of(context).orderIdLabel, "#${order.id}"),
              _infoColumn(S.of(context).orderDateLabel, DateFormat('M/d/yyyy').format(order.date)),
            ],
          ),
          vGap(20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _infoColumn(S.of(context).orderTypeLabel, S.of(context).singleOrder),
              _infoColumn(
                S.of(context).paymentStatusLabel, 
                S.of(context).paid, 
                isPaidBadge: true
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoColumn(String label, String value, {bool isPaidBadge = false}) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.font14grayRegular.copyWith(fontSize: 10.sp)),
          vGap(4),
          if (isPaidBadge)
             Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Text(
                value,
                style: TextStyle(color: Colors.white, fontSize: 10.sp, fontWeight: FontWeight.bold),
              ),
            )
          else
            Text(value, style: AppTextStyles.font14BlackRegular.copyWith(fontWeight: FontWeight.bold, fontSize: 10.sp)),
        ],
      ),
    );
  }
}
