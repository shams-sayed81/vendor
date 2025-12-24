import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/features/settings/widgets/policy_view_body.dart';
import 'package:flutter/material.dart';

class PolicyView extends StatelessWidget {
  const PolicyView({super.key});
  static const String routeName='/policy';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: PolicyViewBody(),
    );
  }
}
