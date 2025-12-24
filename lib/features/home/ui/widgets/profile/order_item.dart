import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class OrderModel {
  final String id;
  final DateTime date;
  final double totalPrice;
  final String status;
  final String orderType;
  final List<OrderProduct> products;
  final List<String> sellers;

  OrderModel({
    required this.id,
    required this.date,
    required this.totalPrice,
    required this.status,
    required this.orderType,
    required this.products,
    required this.sellers,
  });
}

class OrderProduct {
  final String name;
  final int quantity;
  final double price;
  final String image;

  OrderProduct({
    required this.name,
    required this.quantity,
    required this.price,
    required this.image,
  });
}

class OrderItem extends StatelessWidget {
  final OrderModel order;
  const OrderItem({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: AppColors.white,
        border: Border.all(color: AppColors.grey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                order.id,
                style: AppTextStyles.font16BlackRegular
              ),

              Text(
                order.status,
                style: AppTextStyles.font20BlackRegular.copyWith(
                  color: Colors.green,
                ),
              ),
            ],
          ),

          vGap(10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${order.date.year} - ${order.date.month} - ${order.date.day}',
                style: AppTextStyles.font14grayRegular
              ),

              Text(
                '${order.totalPrice} ARD',
                style: AppTextStyles.font20BlackRegular
              ),
            ],
          ),
        ],
      ),
    );
  }
}
