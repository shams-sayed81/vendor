import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/features/settings/widgets/about_view_body.dart';
import 'package:flutter/material.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});
  static const String routeName='/about';



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: AboutViewBody(),
    );
  }
}
