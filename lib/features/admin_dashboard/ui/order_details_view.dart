import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../logic/admin_cubit.dart';

class AdminOrderDetailsView extends StatelessWidget {
  const AdminOrderDetailsView({super.key});

  static const String routeName='/admin_order_details';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Order Details")),
      body: BlocBuilder<AdminCubit, AdminState>(
        builder: (context, state) {

          if (state is AdminLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is OrderDetailsLoaded) {
            final order = state.order;

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// Order ID
                  Text(
                    "Order #${order.id}",
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  /// Status
                  Text("Status: ${order.status}"),

                  const SizedBox(height: 20),

                  /// Products
                  const Text("Products",
                      style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),

                  const SizedBox(height: 10),

                  ...order.products.map((p) => ListTile(
                    leading: Image.network(p.image, width: 50),
                    title: Text(p.name),
                    subtitle: Text("Qty: ${p.quantity}"),
                    trailing: Text("£${p.price}"),
                  )),

                  const Spacer(),

                  /// Total
                  Text(
                    "Total: £${order.totalPrice}",
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            );
          }

          if (state is AdminError) {
            return Center(child: Text(state.message));
          }

          return const SizedBox();
        },
      ),
    );
  }
}