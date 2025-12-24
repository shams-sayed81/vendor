import 'package:flutter/material.dart';
import '../marketplace_home.dart';

class HomeTab extends StatelessWidget {
  static const String routeName = '/homeTab';
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: MarketplaceHome(),
    );
  }
}
