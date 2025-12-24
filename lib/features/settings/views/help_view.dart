import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/features/settings/widgets/help_view_body.dart';
import 'package:flutter/material.dart';

class HelpView extends StatelessWidget {
  const HelpView({super.key});
  static const String routeName='/help';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: HelpViewBody(),
    );
  }
}
