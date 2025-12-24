import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../generated/l10n.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../widgets/cart_item_card.dart';
import '../widgets/cart_summary.dart';
import '../widgets/empty_cart_widget.dart';
import '../../logic/cart_cubit.dart';
import '../../logic/cart_state.dart';
import 'checkout_view.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  static const String routeName = '/shopping_cart';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => context.pop(),
        ),
        title: Text(
          S.of(context).shopping_cart,
          style: AppTextStyles.font20BlackRegular.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,

        actions: [
          BlocBuilder<CartCubit, CartState>(
            builder: (context, state) {
              if (state is CartLoaded && state.items.isNotEmpty) {
                return IconButton(
                  icon: const Icon(Icons.delete_sweep_outlined, color: Colors.red),
                  onPressed: () {
                    context.read<CartCubit>().clearCart();
                  },
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),

      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is CartLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is CartEmpty) {
            return const EmptyCartWidget();
          }

          if (state is CartLoaded) {
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.all(16.w),
                    itemCount: state.items.length,
                    itemBuilder: (context, index) {
                      final item = state.items[index];

                      return CartItemCard(
                        item: item,
                        onUpdateQuantity: (delta) {
                          context
                              .read<CartCubit>()
                              .updateQuantity(item.id, delta);
                        },
                        onDelete: () {
                          context.read<CartCubit>().removeItem(item.id);
                        },
                      );
                    },
                  ),
                ),

                CartSummary(
                  subtotal: state.subtotal,
                  platformFee: state.platformFee,
                  deliveryFee: state.deliveryFee,
                  total: state.total,
                  onCheckout: () {
                    context.push(CheckoutView.routeName);
                  },
                ),
              ],
            );
          }

          if (state is CartError) {
            return Center(
              child: Text(state.message),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}