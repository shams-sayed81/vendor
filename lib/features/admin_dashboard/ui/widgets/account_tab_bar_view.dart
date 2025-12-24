import 'package:flutter/material.dart';

import '../../../../core/helpers/app_decoration.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_feild.dart';
import '../../../../generated/l10n.dart';

class AccountTabBarView extends StatelessWidget {
  const AccountTabBarView({super.key});

  @override
  Widget build(BuildContext context) {
    final s=S.of(context);
    return Align(
      alignment: Alignment.topCenter,

      child: Container(
        margin: EdgeInsets.all(16),
        decoration: AppDecorations.cardDecoration,
        padding: EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment:  CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.person,),
                hGap(5),
                Text(s.account_information , style: AppTextStyles.font16BlackBold),

              ],
            ),
            vGap(10),
            Text(s.name_en),
            vGap(5),
            CustomTextFormField(textInputType: TextInputType.text, ),
            vGap(10),
            Text(s.name_ar),
            vGap(5),
            CustomTextFormField(textInputType: TextInputType.text, ),
            vGap(10),
            Text(s.email),
            vGap(5),
            CustomTextFormField(textInputType: TextInputType.text, ),
            vGap(10),
            Text(s.phone_number),
            vGap(5),
            CustomTextFormField(textInputType: TextInputType.text, ),
            vGap(10),
            Text(s.address),
            vGap(5),
            CustomTextFormField(textInputType: TextInputType.text, ),
            vGap(10),
            CustomButton(text: s.save_changes, onPressed: () {

            },)


          ],
        ),
      ),
    );
  }
}
