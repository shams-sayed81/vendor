import 'package:ebook/features/home/manager/bottom_nav_bar_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/bottom_nav_bar_view_body.dart';


class BottomNavBarView extends StatelessWidget {
  const BottomNavBarView({super.key});
  static const String routeName = '/nav';

  @override
  Widget build(BuildContext context) {
    List<Widget> homeBodies = [
      Container(),
      Container(),
      Container(),
      Container(),
      Container(),
    ];

    return BlocProvider(
      create: (_) => BottomNavBarCubit(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            extendBody: false,
            body: BlocBuilder<BottomNavBarCubit, BottomNavBarState>(
              builder: (context, state) {
                final cubit = context.read<BottomNavBarCubit>();
                return homeBodies[cubit.currentIndex];
              },
            ),
            bottomNavigationBar: BottomNavBarViewBody(),
          );
        },
      ),
    );
  }
}
