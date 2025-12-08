import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/features/auth/ui/views/login_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/onboarding_model.dart';
import '../widgets/onboarding_item.dart';

class OnboardingView extends StatefulWidget {
  static const String routeName = '/onboarding';

  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController pageController = PageController();
  int currentPage = 0;

  late List<OnboardingModel> pages;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    pages = [
      OnboardingModel(
        colors: [AppColors.cyan, AppColors.blue],
        icon: Icons.menu_book,
        title: 'Discover Thousands of Books',
        subTitle:
            'Browse our extensive collection of eBooks across all genres and categories',
      ),
      OnboardingModel(
        icon: Icons.shopping_cart,
        title: 'Easy Purchase & Download',
        subTitle:
            'Buy books securely and download them instantly to your device',
        colors: [AppColors.purple, AppColors.pink],
      ),

      OnboardingModel(
        colors: [AppColors.emerald, AppColors.teal],
        icon: Icons.shelves,
        title: 'Read Anywhere, Anytime',
        subTitle:
            'Access your library offline and sync your reading progress across devices',
      ),
    ];
  }

  void goNext() {
    if (currentPage < pages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        physics: NeverScrollableScrollPhysics(),
        controller: pageController,
        itemCount: pages.length,
        onPageChanged: (index) {
          setState(() {
            currentPage = index;
          });
        },
        itemBuilder: (context, index) {
          final model = pages[index];
          return OnboardingItem(
            onboardingModel: model,
            onNext: goNext,
            skip: () => context.go(LoginView.routeName),
            isLastPage: index == pages.length - 1,
            controller: pageController,
          );
        },
      ),
    );
  }
}
