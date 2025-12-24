import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:ebook/features/admin_dashboard/ui/admin_layout.dart';
import 'package:ebook/features/admin_dashboard/ui/order_details_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../logic/admin_cubit.dart';

class AdminOrdersView extends StatefulWidget {
  const AdminOrdersView({super.key});
  static const String routeName ='/admin_orders';


  @override
  State<AdminOrdersView> createState() => _AdminOrdersViewState();
}

class _AdminOrdersViewState extends State<AdminOrdersView> {

  @override
  void initState() {
    super.initState();
    context.read<AdminCubit>().getDashboardData();
  }

  @override
  Widget build(BuildContext context) {
    return AdminLayout(body: BlocBuilder<AdminCubit, AdminState>(
      builder: (context, state) {
        if (state is AdminLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is AdminLoaded) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.recentOrders.length,
            itemBuilder: (context, index) {
              final order = state.recentOrders[index];

              return GestureDetector(
                onTap: () {
                  context.read<AdminCubit>().getOrderDetails(order.id);

                  context.push(
                    AdminOrderDetailsView.routeName,
                    extra:  order
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Color(0xFF46A7FF)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                              backgroundColor: Color(0xFF46A7FF),
                              child: const Icon(Icons.card_travel_rounded, color: Colors.white)),
                          hGap(10),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(order.id,
                                    style: AppTextStyles.font16BlackBold),

                      hGap(5),
                                Text(
                                  "${order.date}",
                                  style: AppTextStyles.font14grayRegular.copyWith(fontSize: 10.sp),
                                ),


                              ],
                            ),
                          ),

                          _buildStatus(order.status),
                        ],
                      ),
                      vGap(10),
                      Row(
                        children: [
                        Flexible(child: Image.network(order.products.first.image  , fit: BoxFit.cover,), ),
                          hGap(10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(order.id,
                                  style: const TextStyle(fontWeight: FontWeight.bold)),

                              const SizedBox(height: 4),

                              Text(
                                "${order.date}",
                                style: const TextStyle(color: Colors.grey),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                order.products.first.name,
                                style: AppTextStyles.font14grayRegular,
                              ),

                              if (order.products.length > 1)
                                Text(
                                  "+${order.products.length - 1} more",
                                  style: const TextStyle(color: Colors.grey),
                                ),

                              const SizedBox(height: 4),

                              Text(
                                "£${order.totalPrice}",
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          );
        }

        if (state is AdminError) {
          return Center(child: Text(state.message));
        }

        return const SizedBox();
      },
    ), currentRoute: 'orders', title: 'Orders');
  }

  Widget _buildStatus(String status) {
    Color color;

    switch (status) {
      case 'Delivered':
        color = Colors.green;
        break;
      case 'Cancelled':
        color = Colors.red;
        break;
      case 'Delivering':
        color = Colors.blue;
        break;
      default:
        color = Colors.orange;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status,
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }
}