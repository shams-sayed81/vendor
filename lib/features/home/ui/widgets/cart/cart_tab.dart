import 'package:flutter/material.dart';


import '../../../../../generated/l10n.dart';
import '../../../data/models/book_model.dart';
import '../../../data/models/cart_item_model.dart';
import 'cart_view_body.dart';

import 'empty_cart_widget.dart';


class CartTab extends StatefulWidget {
  const CartTab({super.key});

  @override
  State<CartTab> createState() => _CartTabState();
}

class _CartTabState extends State<CartTab> {
  late List<CartItemModel> cartItems;
  bool initialized = false;

  @override
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!initialized) {
      final s = S.of(context);

      cartItems = [
        CartItemModel(
          book: BookModel(
            name: s.start_shopping,
            author: s.start_shopping,
            price: 11.25,
            discount: 10
          ),
          quantity: 2,
        ),
        CartItemModel(
          book: BookModel(
            name: s.start_shopping,
            author: s.start_shopping,
            price: 5.0,
          ),
          quantity: 1,
        ),
      ];

      initialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return  cartItems.isEmpty
        ? EmptyCartWidget()
        : CartViewBody(
            cartItems: cartItems,
            onUpdate: (updatedList) {
              setState(() {
                cartItems = updatedList;
              });
            },
          );
  }
}
