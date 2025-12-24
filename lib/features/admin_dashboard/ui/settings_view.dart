import 'package:ebook/core/helpers/app_decoration.dart';
import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:ebook/core/widgets/custom_button.dart';
import 'package:ebook/core/widgets/custom_text_feild.dart';
import 'package:ebook/features/admin_dashboard/ui/admin_layout.dart';
import 'package:ebook/features/admin_dashboard/ui/widgets/account_tab_bar_view.dart';
import 'package:ebook/features/admin_dashboard/ui/widgets/payment_tab_bar_view.dart';
import 'package:ebook/features/admin_dashboard/ui/widgets/security_tab_bar_view.dart';
import 'package:ebook/features/admin_dashboard/ui/widgets/shipping_tab_bar_view.dart';
import 'package:flutter/material.dart';

import '../../../generated/l10n.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});
  static const String routeName = '/admin_settings';

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return AdminLayout(
      body: DefaultTabController(
        length: 4,
        child: Column(
          children: [
            TabBar(
              labelColor: AppColors.teal,
              indicatorColor: Colors.transparent,
              indicator: BoxDecoration(color: Colors.transparent),
              tabs: [
                Tab(icon: Icon(Icons.person_outline), text: s.account),
                Tab(
                  icon: Icon(Icons.local_shipping_outlined),
                  text: s.shipping,
                ),
                Tab(icon: Icon(Icons.attach_money), text: s.payment),
                Tab(icon: Icon(Icons.security), text: s.security),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  AccountTabBarView(),
                  ShippingTabBarView(),
                  PaymentTabBarView(),
                  SecurityTabBarView(),
                ],
              ),
            ),
          ],
        ),
      ),
      currentRoute: 'settings',
      title: 'Settings',
    );
  }
}
