import 'package:flutter/material.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'widgets/super_admin_drawer.dart';

class SuperAdminLayout extends StatelessWidget {
  final Widget body;
  final String currentRoute;
  final String title;

  const SuperAdminLayout({
    super.key,
    required this.body,
    required this.currentRoute,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F9FA),
      drawer: SuperAdminDrawer(currentRoute: currentRoute),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(title, style: AppTextStyles.font20BlackRegular),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      body: body,
    );
  }
}
