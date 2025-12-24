import 'package:flutter/material.dart';

import '../../../../core/helpers/app_decoration.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_feild.dart';
import '../../../../generated/l10n.dart';

class SecurityTabBarView extends StatelessWidget {
  const SecurityTabBarView({super.key});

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
                Icon(Icons.admin_panel_settings_outlined,),
                hGap(5),
                Text(s.security , style: AppTextStyles.font16BlackBold),

              ],
            ),
            vGap(10),
            Text(s.current_password),
            vGap(5),
            CustomTextFormField(textInputType: TextInputType.visiblePassword, ),
            vGap(10),
            Text(s.new_password),
            vGap(5),
            CustomTextFormField(textInputType: TextInputType.visiblePassword, ),
            vGap(10),
            Text(s.confirm_password),
            vGap(5),
            CustomTextFormField(textInputType: TextInputType.visiblePassword, ),
            vGap(10),

            CustomButton(text: s.update_password, onPressed: () {

            },)


          ],
        ),
      ),
    );
  }
}
