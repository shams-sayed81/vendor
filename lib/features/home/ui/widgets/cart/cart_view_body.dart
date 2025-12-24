import 'package:ebook/features/home/ui/widgets/cart/promo_code_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/helpers/spacing.dart';
import '../../../../../core/widgets/custom_cart_appbar.dart';
import '../../../data/models/cart_item_model.dart';
import 'cart_item.dart';
import 'order_summary.dart';

class CartViewBody extends StatefulWidget {
  final List<CartItemModel> cartItems;
  final Function(List<CartItemModel>) onUpdate;
  const CartViewBody({super.key, required this.cartItems, required this.onUpdate});

  @override
  State<CartViewBody> createState() => _CartViewBodyState();
}

class _CartViewBodyState extends State<CartViewBody> {
  String? appliedPromoCode;


  double discount = 0.0;

  double get subtotal =>
      widget.cartItems.fold(0, (sum, item) => sum + item.totalPrice);

  double get tax => double.parse((0.15 * subtotal).toStringAsFixed(2));

  double get total => subtotal + tax - discount;

  double get totalSale {
    return widget.cartItems.fold(0, (sum, item) => sum + item.totalDiscount);
  }



  void increaseQuantity(int index) {
    setState(() {
      widget.cartItems[index] = widget.cartItems[index].copyWith(
        quantity: widget.cartItems[index].quantity + 1,
      );
    });
    widget.onUpdate(widget.cartItems);
  }

  void decreaseQuantity(int index) {
    setState(() {
      if (widget.cartItems[index].quantity > 1) {
        widget.cartItems[index] = widget.cartItems[index].copyWith(
          quantity: widget.cartItems[index].quantity - 1,
        );
      }
    });
    widget.onUpdate(widget.cartItems);
  }

  void _removeItem(int index) {
    setState(() {
      widget.cartItems.removeAt(index);
    });
    widget.onUpdate(widget.cartItems);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            CustomCartAppbar(value: subtotal - discount , isSale: totalSale > 0, sale: totalSale,),
            ListView.builder(
              itemCount: widget.cartItems.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) => CartItem(
                item: widget.cartItems[index],
                onIncrease: () => increaseQuantity(index),
                onDecrease: () => decreaseQuantity(index),
                onRemove: () => _removeItem(index),
              ),
            ),

            vGap(12.h),

            /// Promo Code
            PromoCodeWidget(
              onApply: (code, disc) {
                setState(() {
                  appliedPromoCode = code.isEmpty ? null : code;
                  discount = disc.toDouble();
                });
              },
            ),


            vGap(12.h),

            OrderSummaryCard(subtotal:subtotal ,total: total, tax: tax, ),



            vGap(16.h),



          ],
        ),
      ),
    );
  }
}
