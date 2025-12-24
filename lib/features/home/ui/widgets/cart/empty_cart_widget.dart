import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../generated/l10n.dart';


class EmptyCartWidget extends StatefulWidget {
  const EmptyCartWidget({super.key});

  @override
  State<EmptyCartWidget> createState() => _EmptyCartWidgetState();
}

class _EmptyCartWidgetState extends State<EmptyCartWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);

    _animation = Tween<double>(
      begin: -40,
      end: -80,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.shopping_cart, style: AppTextStyles.font20BlackRegular),
              vGap(5),
              Text(
                s.your_cart_is_empty,
                style: AppTextStyles.font14grayRegular,
              ),
              vGap(5),
               Divider(color: AppColors.grey, thickness: 2,),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(child: SizedBox()),
                          Container(
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: AppColors.teal.withValues(alpha: 0.2),
                            ),
                            child: Icon(
                              Icons.shopping_bag_outlined,
                              color: AppColors.teal,
                              size: 100.sp,
                            ),
                          ),

                          hGap(55),

                          AnimatedBuilder(
                            animation: _animation,
                            builder: (context, child) {
                              return Transform.translate(
                                offset: Offset(0, _animation.value),
                                child: child,
                              );
                            },
                            child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Color(0xffFFEE58),
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: SvgPicture.asset(
                                'assets/images/starr.svg',
                                width: 30,
                                colorFilter: ColorFilter.mode(
                                  Colors.brown,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      vGap(15),
                      Text(
                        s.your_cart_is_empty,
                        style: AppTextStyles.font16BlackRegular,
                      ),
                      vGap(15),
                      Text(
                        s.empty_cart_description,
                        style: AppTextStyles.font14grayRegular,
                        textAlign: TextAlign.center,
                      ),
                      vGap(20),
                      Text(s.start_shopping , style: AppTextStyles.font25BlackRegular.copyWith(color: AppColors.teal),)
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
