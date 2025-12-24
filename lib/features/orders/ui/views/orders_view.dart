import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';
import '../../logic/orders_cubit.dart';
import '../../logic/orders_state.dart';
import '../../data/models/order_model.dart';
import 'order_details_view.dart';

class OrdersView extends StatelessWidget {
  const OrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrdersCubit()..fetchOrders(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: Row(
            children: [
              Icon(Icons.shopping_bag_outlined, color: Colors.black, size: 24.sp),
              hGap(12),
              Text(
                S.of(context).myOrders,
                style: AppTextStyles.font20BlackRegular.copyWith(fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              BlocBuilder<OrdersCubit, OrdersState>(
                builder: (context, state) {
                  if (state is OrdersLoaded) {
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        color: AppColors.blue,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        "${state.orders.length} ${S.of(context).orders}",
                        style: AppTextStyles.font14WhiteRegular.copyWith(fontSize: 12.sp, fontWeight: FontWeight.bold),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
        body: BlocBuilder<OrdersCubit, OrdersState>(
          builder: (context, state) {
            if (state is OrdersLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is OrdersEmpty) {
              return _buildEmptyState(context);
            } else if (state is OrdersLoaded) {
              return ListView.builder(
                padding: EdgeInsets.all(16.w),
                itemCount: state.orders.length,
                itemBuilder: (context, index) {
                  return _buildOrderCard(context, state.orders[index]);
                },
              );
            } else if (state is OrdersError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_bag_outlined, size: 100.sp, color: Colors.grey.shade300),
          vGap(24),
          Text(
            S.of(context).noOrdersYet,
            style: AppTextStyles.font20BlackRegular.copyWith(fontWeight: FontWeight.bold),
          ),
          vGap(8),
          Text(
            S.of(context).noOrdersYetSubtitle,
            style: AppTextStyles.font14grayRegular,
          ),
          vGap(32),
          SizedBox(
            width: 200.w,
            child: ElevatedButton(
              onPressed: () => context.go('/nav'), // Navigate back to marketplace/home
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.blue,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                padding: EdgeInsets.symmetric(vertical: 14.h),
              ),
              child: Text(S.of(context).startShopping, style: AppTextStyles.font16WhiteBold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context, OrderModel order) {
    return GestureDetector(
      onTap: () => context.push(OrderDetailsView.routeName, extra: order),
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha:0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color: AppColors.blue.withValues(alpha:0.1),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Icon(Icons.shopping_bag, color: AppColors.blue, size: 20.sp),
                      ),
                      hGap(12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${S.of(context).orderIdPrefix}${order.id}",
                              style: AppTextStyles.font14BlackRegular.copyWith(fontWeight: FontWeight.bold),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              DateFormat('MMMM d, yyyy @ hh:mm a').format(order.date),
                              style: AppTextStyles.font14grayRegular.copyWith(fontSize: 10.sp),
                            ),
                          ],
                        ),
                      ),
                      _getStatusBadge(context, order.status),
                    ],
                  ),
                  vGap(16),
                  // MOCK ITEM PREVIEW
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: Image.network(
                          order.items.first.productImage,
                          width: 40.w,
                          height: 40.w,
                          fit: BoxFit.cover,
                          errorBuilder: (c, e, s) => Container(color: Colors.grey.shade100),
                        ),
                      ),
                      hGap(12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              order.items.first.productName,
                              style: AppTextStyles.font14BlackRegular.copyWith(fontWeight: FontWeight.bold, fontSize: 12.sp),
                            ),
                            Text(
                              "${S.of(context).quantityPrefix} ${order.items.first.quantity}",
                              style: AppTextStyles.font14grayRegular.copyWith(fontSize: 10.sp),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "${order.itemsCount} ${order.itemsCount == 1 ? S.of(context).item : S.of(context).items}",
                    style: AppTextStyles.font14grayRegular.copyWith(fontSize: 12.sp),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        S.of(context).totalPrefix,
                        style: AppTextStyles.font14grayRegular.copyWith(fontSize: 10.sp),
                      ),
                      Text(
                        "EG${order.totalPrice.toStringAsFixed(2)}",
                        style: AppTextStyles.font16BlackBold.copyWith(color: AppColors.blue),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _getStatusBadge(BuildContext context, OrderStatus status) {
    Color color;
    String text;

    switch (status) {
      case OrderStatus.newOrder:
        color = AppColors.blue;
        text = S.of(context).newOrder;
        break;
      case OrderStatus.onTheWay:
        color = AppColors.teal;
        text = S.of(context).inTransit;
        break;
      case OrderStatus.delivered:
        color = Colors.green;
        text = S.of(context).delivered;
        break;
      case OrderStatus.canceled:
        color = Colors.red;
        text = S.of(context).canceled;
        break;
      default:
        color = Colors.orange;
        text = S.of(context).pending;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha:0.1),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (status == OrderStatus.onTheWay) ...[
            Icon(Icons.local_shipping_outlined, color: color, size: 12.sp),
            hGap(4),
          ],
           if (status == OrderStatus.newOrder) ...[
            Icon(Icons.restore, color: color, size: 12.sp),
            hGap(4),
          ],
          Text(
            text,
            style: TextStyle(color: color, fontSize: 10.sp, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
