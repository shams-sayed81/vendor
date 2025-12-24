import 'package:ebook/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../../../orders/ui/views/orders_view.dart';
import '../widgets/bottom_nav_bar_view_body.dart';
import '../widgets/tabs/home.dart';
import '../widgets/tabs/profile_tab.dart';
import '../widgets/manager/bottom_nav_bar_cubit.dart';

class BottomNavBarView extends StatefulWidget {
  const BottomNavBarView({super.key});
  static const String routeName = '/nav';

  @override
  State<BottomNavBarView> createState() => BottomNavBarViewState();
}

class BottomNavBarViewState extends State<BottomNavBarView> {
 static final GlobalKey<ScaffoldState> scaffoldKey =GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    List<Widget> homeBodies = [
      HomeTab(),
      OrdersView(),
      ProfileTab()
    ];

    return BlocProvider(
      create: (_) => BottomNavBarCubit(),
      child: SafeArea(
        child: Scaffold(
          key: scaffoldKey,
          backgroundColor: AppColors.white,
          extendBody: false,
          body: BlocBuilder<BottomNavBarCubit, BottomNavBarState>(
            builder: (context, state) {
              final cubit = context.read<BottomNavBarCubit>();
              return homeBodies[cubit.currentIndex];
            },
          ),
          bottomNavigationBar: BottomNavBarViewBody(),
        ),
      ),
    );
  }
}
