import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/features/settings/widgets/terms_view_body.dart';
import 'package:flutter/material.dart';

class TermsView extends StatelessWidget {
  const TermsView({super.key});
  static const String routeName='/terms';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: TermsViewBody(
      ),
    );
  }
}
