import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/features/settings/widgets/toggle_language_view_body.dart';
import 'package:flutter/material.dart';

class ToggleLanguageView extends StatelessWidget {
  const ToggleLanguageView({super.key});
  static const String routeName='/language';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: ToggleLanguageViewBody(),
    );
  }
}
