import 'package:flutter/material.dart';

import '../../../../core/helpers/app_decoration.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/custom_text_feild.dart';
import '../../../../generated/l10n.dart';

class PaymentTabBarView extends StatelessWidget {
  const PaymentTabBarView({super.key});

  @override
  Widget build(BuildContext context) {
    final s= S.of(context);
    final List<String> methods =[
      s.visa,
      s.mastercard,
      s.paypal
    ];
    return  Align(
      alignment: Alignment.topCenter,

      child: Container(
        margin: EdgeInsets.all(16),
        decoration: AppDecorations.cardDecoration,
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(Icons.attach_money_outlined,),
                hGap(5),
                Text(s.payment_settings , style: AppTextStyles.font16BlackBold),

              ],
            ),
            vGap(10),
            Text(s.current_balance),
            vGap(5),
            CustomTextFormField(textInputType: TextInputType.text, ),
            vGap(10),
            Text(s.available_payment_methods, style: AppTextStyles.font14grayRegular,),
            vGap(5),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: methods.map((e) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.blueAccent.withValues(alpha: .7),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    e,
                    style: AppTextStyles.font14BlackRegular,
                  ),
                );
              }).toList(),
            )
          ],
        ),
      ),
    );
  }
}
