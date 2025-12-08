import 'dart:math';
import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:ebook/features/onboarding/ui/views/onboarding_page_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AnimatedSplash extends StatefulWidget {
  static const String routeName='/splash';
  const AnimatedSplash({super.key});

  @override
  State<AnimatedSplash> createState() => _AnimatedSplashState();
}

class _AnimatedSplashState extends State<AnimatedSplash>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotation;
  late Animation<double> _fadeTitle;
  late Animation<double> _fadeSubTitle;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    _rotation = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: pi / 6), weight: 1),
      TweenSequenceItem(
        tween: Tween(begin: pi / 6, end: -pi / 6),
        weight: 1,
      ),
      TweenSequenceItem(tween: Tween(begin: -pi / 6, end: 0.0), weight: 1),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _fadeTitle = CurvedAnimation(
      parent: _controller,
      curve: Interval(0.6, 0.8, curve: Curves.easeIn),
    );

    _fadeSubTitle = CurvedAnimation(
      parent: _controller,
      curve: Interval(
        0.8,
        1.0,
        curve: Curves.easeIn,
      ),
    );

    _controller.forward().whenComplete(() {
      Future.delayed(Duration(milliseconds: 400), () {
        if (mounted) context.go(OnboardingView.routeName);
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.teal,

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Transform.rotate(angle: _rotation.value, child: child);
              },
              child: Icon(
                Icons.menu_book_sharp,
                size: 100,
                color: AppColors.white,
              ),
            ),

            SizedBox(height: 20),

            FadeTransition(
              opacity: _fadeTitle,
              child: Text(
                "Al-Mashreq",
                style: AppTextStyles.font25WhiteRegular,
              ),
            ),
            FadeTransition(
              opacity: _fadeSubTitle,
              child: Text(
                "Your Digital Library",
                style: AppTextStyles.font20WhiteRegular,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
