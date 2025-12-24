import 'package:ebook/core/helpers/app_decoration.dart';
import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:ebook/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../../generated/l10n.dart';

class SubscriptionCard extends StatelessWidget {
  const SubscriptionCard({super.key});

  @override
  Widget build(BuildContext context) {
    final s=S.of(context);
    return Container(
      decoration: AppDecorations.cardDecoration,
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: Colors.amberAccent.shade100.withValues(alpha: 0.6),
              ),
              child: FaIcon(FontAwesomeIcons.crown, color: Colors.amberAccent.shade700,),
            ),
            hGap(10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.free_plan, style: AppTextStyles.font16BlackBold,),
                vGap(5),
                Text(s.limited_access, style: AppTextStyles.font14grayRegular,)
              ],
            ),
            ],
          ),
          vGap(10),
          CustomButton(
            color:Colors.amberAccent.shade700,
            text: s.subscribe_now_price, onPressed: () {

          },)
        ],
      ),
    );
  }
}
