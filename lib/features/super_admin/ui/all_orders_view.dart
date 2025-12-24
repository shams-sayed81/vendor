import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';
import '../data/models/super_admin_models.dart';
import '../data/repos/super_admin_repo.dart';
import '../logic/orders_cubit.dart';
import 'super_admin_layout.dart';

class AllOrdersView extends StatelessWidget {
  static const String routeName = '/super_admin_orders';

  const AllOrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrdersCubit(SuperAdminRepository())..getAllOrders(),
      child: SuperAdminLayout(
        title: S.of(context).allOrders,
        currentRoute: routeName,
        body: BlocBuilder<OrdersCubit, OrdersState>(
          builder: (context, state) {
            if (state is OrdersLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is OrdersLoaded) {
              final jointOrdersCount = state.orders.where((o) => o.isJoint).length;
              return SingleChildScrollView(
                padding: EdgeInsets.all(20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(S.of(context).allOrders, style: AppTextStyles.font25BlackRegular.copyWith(fontWeight: FontWeight.bold)),
                    vGap(4),
                    Text(S.of(context).totalOrdersCount(state.orders.length, jointOrdersCount), style: AppTextStyles.font14grayRegular),
                    vGap(24),
                    ...state.orders.map((order) => Padding(
                      padding: EdgeInsets.only(bottom: 16.h),
                      child: _buildOrderCard(context, order),
                    )),
                  ],
                ),
              );
            } else if (state is OrdersEmpty) {
              return Center(child: Text(S.of(context).noOrdersYet));
            } else if (state is OrdersError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context, SuperAdminOrderModel order) {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.black.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8.w,
                      runSpacing: 4.h,
                      children: [
                        Text(
                          '#${order.id}',
                          style: AppTextStyles.font16BlackBold.copyWith(fontSize: 18.sp),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        _buildStatusBadge(order.status),
                        if (order.isJoint) _buildJointOrderBadge(context),
                      ],
                    ),
                    vGap(8),
                    Text(order.date, style: AppTextStyles.font14grayRegular),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(S.of(context).totalAmount, style: AppTextStyles.font14grayRegular.copyWith(fontSize: 10.sp)),
                  Text(S.of(context).amountWithCurrency(order.amount.toStringAsFixed(2)), style: AppTextStyles.font20BlackRegular.copyWith(fontWeight: FontWeight.bold)),
                  Text('${S.of(context).platformFeeLabel} ${S.of(context).amountWithCurrency(order.platformFee.toStringAsFixed(2))}', style: AppTextStyles.font14BlackRegular.copyWith(fontSize: 12.sp, color: Colors.green)),
                ],
              ),
            ],
          ),
          vGap(16),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: order.sellers.map((s) => Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
              decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(4.r)),
              child: Text(s, style: TextStyle(color: Colors.white, fontSize: 10.sp, fontWeight: FontWeight.bold)),
            )).toList(),
          ),
          if (order.isJoint && order.sellerStatus != null) ...[
            vGap(16),
            const Divider(),
            vGap(16),
            Text('${S.of(context).preparationStatus}:', style: AppTextStyles.font14grayRegular.copyWith(fontWeight: FontWeight.bold, color: Colors.black87)),
            vGap(12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: order.sellerStatus!.entries.map((e) => Padding(
                  padding: EdgeInsets.only(right: 24.w),
                  child: Row(
                    children: [
                      Text('${e.key}: ', style: AppTextStyles.font14grayRegular.copyWith(fontSize: 12.sp)),
                      Icon(e.value == 'Completed' ? Icons.check_circle : Icons.hourglass_empty, color: e.value == 'Completed' ? Colors.green : Colors.orange, size: 14),
                      hGap(4),
                      Text(e.value == 'Completed' ? S.of(context).completed : S.of(context).waiting,
                           style: TextStyle(color: e.value == 'Completed' ? Colors.green : Colors.orange, fontSize: 12.sp, fontWeight: FontWeight.bold)),
                    ],
                  ),
                )).toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color = AppColors.blue;
    if (status == 'preparing') color = Colors.orange;
    if (status == 'delivered') color = Colors.green;
    if (status == 'new') color = Colors.cyan;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12.r), border: Border.all(color: color)),
      child: Text(status.toUpperCase(), style: TextStyle(color: color, fontSize: 10.sp, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildJointOrderBadge(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12.r), border: Border.all(color: Colors.black26)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.people, size: 12, color: Colors.black54),
          hGap(4),
          Text(S.of(context).jointOrder, style: TextStyle(color: Colors.black54, fontSize: 10.sp, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
