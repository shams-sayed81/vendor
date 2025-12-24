import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/ui/widgets/profile/order_item.dart';
import '../../generated/l10n.dart';

class HistoryBottomSheet {
  static Future<void> show({required BuildContext context , required List<OrderModel> orders}) async {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final s = S.of(context);
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 25,
            top: 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(s.orderHistory , style: AppTextStyles.font16BlackBold,) ,
                  IconButton(onPressed: ()=> context.pop(), icon: Icon(Icons.close)),
                ],
              ),
              Text(s.orderHistoryDesc, style: AppTextStyles.font14grayRegular,),
              vGap(15),
              SizedBox(
                height: 200,
                child: ListView.separated(itemBuilder: (context, index) => OrderItem(order: orders[index]),
                    separatorBuilder: (context, index) => vGap(5), itemCount: orders.length),
              )

            ],
          ),
        );
      },
    );
  }
}
