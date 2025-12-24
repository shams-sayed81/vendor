import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

import '../../generated/l10n.dart';

class CustomCartAppbar extends StatelessWidget {
  final double value;
  final double? sale;
  final   bool isSale ;
  const CustomCartAppbar({super.key, required this.value , this.isSale=false, this.sale});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    double freeShippingThreshold = 77;
    double remaining = (freeShippingThreshold - value).clamp(
      0,
      freeShippingThreshold,
    );
    double progress = (value / freeShippingThreshold).clamp(0.0, 1.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(s.shopping_cart, style: AppTextStyles.font20BlackRegular),
            if (isSale)
              Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.green,
                ),
                child: Text('Save $sale' , style: AppTextStyles.font14WhiteRegular,),
              ),
          ],
        ),
        vGap(20),
        Row(
          children: [
            Expanded(
              child: LinearProgressIndicator(
                borderRadius: BorderRadius.circular(10),
                color: Colors.green,
                value: progress,
                minHeight: 5,
              ),
            ),
            hGap(5),
            remaining == 0
                ? Text(
                    s.free_shipping,
                    style: AppTextStyles.font14grayRegular.copyWith(
                      color: Colors.green,
                    ),
                  )
                : Text('${remaining.toStringAsFixed(0)} ${s.to_free_shipping}'),
          ],
        ),
      ],
    );
  }
}
