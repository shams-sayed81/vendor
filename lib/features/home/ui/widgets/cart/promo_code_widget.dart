import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:ebook/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../generated/l10n.dart';


class PromoCodeWidget extends StatefulWidget {
  final Function(String code, int discount) onApply;


  const PromoCodeWidget({super.key, required this.onApply,});

  @override
  State<PromoCodeWidget> createState() => _PromoCodeWidgetState();
}

class _PromoCodeWidgetState extends State<PromoCodeWidget> {
  int? selectedIndex;
  final List<String> promoCodes = ['WELCOME10','SAVE20' , 'BOOK15'];
  final List<int> discounts = [10, 20, 15];
  bool useDiscount = false;
  late TextEditingController promoController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    promoController=TextEditingController();
  }

   @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    promoController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.orange),
      ),
      child: Builder(
        builder: (context) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: Colors.orange,
                    ),
                    child: Icon(
                      Icons.card_giftcard,
                      color: AppColors.white,
                      size: 25.sp,
                    ),
                  ),
                  hGap(10),
                  Text(s.promo_code, style: AppTextStyles.font16BlackRegular),
                ],
              ),
              vGap(10),
              selectedIndex == null?
              Column(
                children: [
                  SizedBox(
                    height: 50,
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: TextFormField(
                            controller:  promoController,
                            cursorColor: Colors.orangeAccent,
                            decoration: InputDecoration(
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: BorderSide(color: Colors.red),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: BorderSide(color: Colors.orange),
                              ),
                              hintText: s.enter_promo_code,
                              hintStyle: AppTextStyles.font14grayRegular,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: BorderSide(color: Colors.orange),
                              ),
                              filled: true,
                              fillColor: AppColors.white,
                            ),
                          ),
                        ),
                        hGap(5),
                        Expanded(
                          flex: 1,
                          child: CustomButton(
                            text: s.apply,
                            onPressed: () {
                            },
                            color: Colors.orange,
                            textStyle: AppTextStyles.font14WhiteRegular,
                          ),
                        ),
                      ],
                    ),
                  ),
                  vGap(15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(promoCodes.length, (index) {
                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                              promoController.text = promoCodes[index];
                            });
                            widget.onApply(promoCodes[index], discounts[index]);

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Row(
                                  children: [
                                    Icon(Icons.check_circle, color: AppColors.black),
                                    hGap(10),
                                    Text(
                                       s.coupon_applied,
                                      style: AppTextStyles.font16BlackRegular,
                                    ),
                                  ],
                                ),
                                duration: const Duration(seconds: 2),
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: AppColors.white,
                              ),
                            );
                          },
                          child: discount(code: promoCodes[index] , percentage: discounts[index]),
                        ),
                      );
                    }),
                  ),
                ],
              ) : Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.white,
                    border: Border.all(
                        color: Colors.green
                    )
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: Colors.green.withValues(alpha: 0.3),
                      ),
                      child: Icon(
                        Icons.check_circle_outline,
                        color: Colors.green,
                        size: 25.sp,
                      ),
                    ),
                    hGap(10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                      Text(promoController.text.trim(), style: AppTextStyles.font16BlackRegular),
                      Text(s.coupon_applied, style: AppTextStyles.font14WhiteRegular.copyWith(color: Colors.green)),

                    ],),
                    const Spacer(),
                    IconButton(onPressed:(){
                      setState(() {
                        selectedIndex=null;
                        promoController.clear();
                      });
                      widget.onApply('', 0);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Row(
                            children: [
                              Icon(Icons.check_circle, color: AppColors.black),
                              hGap(10),
                              Text(
                                s.coupon_removed,
                                style: AppTextStyles.font16BlackRegular,
                              ),
                            ],
                          ),
                          duration: const Duration(seconds: 2),
                          behavior: SnackBarBehavior.floating,
                          backgroundColor: AppColors.white,
                        ),
                      );
                    } , icon: Icon(Icons.delete_outline , color: AppColors.red,))
                  ],
                ),
              ),
            ],
          );
        }
      ),
    );
  }

  Widget discount ({required String code , required int percentage }){
    return Container(
      padding: EdgeInsets.symmetric(vertical: 15),
      margin: EdgeInsets.all(2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.white,
        border: Border.all(
          color: Colors.orange
        )
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(child: Text(code , style: AppTextStyles.font14grayRegular.copyWith(color: Colors.orange ,  fontSize: 12),)),
          hGap(3),
          Text('$percentage %')
        ],
      ),
    );
  }
}
