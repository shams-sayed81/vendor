import 'package:flutter/material.dart';

import '../../../../core/helpers/app_decoration.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_feild.dart';
import '../../../../generated/l10n.dart';

class ShippingTabBarView extends StatefulWidget {
  const ShippingTabBarView({super.key});

  @override
  State<ShippingTabBarView> createState() => _ShippingTabBarViewState();
}

class _ShippingTabBarViewState extends State<ShippingTabBarView> {
  List<ShippingRowControllers> rows = [
    ShippingRowControllers(
      weightController: TextEditingController(),
      priceController: TextEditingController(),
    ),
  ];
  List<GovernmentShipping> governments = [];

  @override
  void initState() {
    super.initState();

    governments = [
      GovernmentShipping(
        name: "Cairo",
        basePriceController: TextEditingController(text: "30"),
        multiplierController: TextEditingController(text: "1"),
      ),
      GovernmentShipping(
        name: "Giza",
        basePriceController: TextEditingController(text: "25"),
        multiplierController: TextEditingController(text: "1"),
      ),
    ];
  }
  void addRow() {
    setState(() {
      rows.add(
        ShippingRowControllers(
          weightController: TextEditingController(),
          priceController: TextEditingController(),
        ),
      );
    });
  }

  void deleteRow(int index) {
    if (rows.length == 1) return;

    setState(() {
      rows[index].weightController.dispose();
      rows[index].priceController.dispose();
      rows.removeAt(index);
    });
  }

  @override
  void dispose() {
    for (var row in rows) {
      row.weightController.dispose();
      row.priceController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.all(16),
            decoration: AppDecorations.cardDecoration,
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.monitor_weight_outlined,
                        color: Colors.blueAccent),
                    hGap(5),
                    Text(s.weight_rates,
                        style: AppTextStyles.font16BlackBold),
                  ],
                ),

                Text(
                  s.set_shipping_by_weight,
                  style: AppTextStyles.font14grayRegular,
                ),

                vGap(10),

                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: rows.length,
                  itemBuilder: (context, index) {
                    final item = rows[index];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(s.weight_limit),
                                vGap(5),
                                CustomTextFormField(
                                  controller: item.weightController,
                                  textInputType: TextInputType.number,
                                ),
                              ],
                            ),
                          ),

                          hGap(5),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(s.price_egp),
                                vGap(5),
                                CustomTextFormField(
                                  controller: item.priceController,
                                  textInputType: TextInputType.number,
                                ),
                              ],
                            ),
                          ),

                          if (rows.length > 1) ...[
                            hGap(5),
                            IconButton(
                              onPressed: () => deleteRow(index),
                              icon: Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ],
                      ),
                    );
                  },
                ),

                vGap(10),

                CustomButton(text: s.add_weight_range, onPressed: addRow)
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.all(16),
            decoration: AppDecorations.cardDecoration,
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.check_box_outline_blank,
                        color: Colors.blueAccent),
                    hGap(5),
                    Text(s.box_prices,
                        style: AppTextStyles.font16BlackBold),
                  ],
                ),

                Text(
                  s.set_box_cost,
                  style: AppTextStyles.font14grayRegular,
                ),

                vGap(10),

                Text(s.small_box),
                vGap(5),
                CustomTextFormField(textInputType: TextInputType.number, ),
                vGap(10),
                Text(s.medium_box),
                vGap(5),
                CustomTextFormField(textInputType: TextInputType.number, ),
                vGap(10),
                Text(s.large_box),
                vGap(5),
                CustomTextFormField(textInputType: TextInputType.number, ),
                vGap(10),
                Text(s.extra_large_box),
                vGap(5),
                CustomTextFormField(textInputType: TextInputType.number, ),

              ],
            ),
          ),
          Container(
            margin: EdgeInsets.all(16),
            decoration: AppDecorations.cardDecoration,
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.location_on_outlined, color: Colors.blueAccent),
                    hGap(5),
                    Text(s.shipping,
                        style: AppTextStyles.font16BlackBold),
                  ],
                ),

                vGap(10),

                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: governments.length,
                  itemBuilder: (context, index) {
                    final item = governments[index];

                    return Container(
                      margin: EdgeInsets.only(bottom: 12),
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: AppTextStyles.font16BlackBold,
                          ),

                          vGap(10),

                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(s.base_price_egp),
                                    vGap(5),
                                    CustomTextFormField(
                                      controller: item.basePriceController,
                                      textInputType: TextInputType.number,
                                    ),
                                  ],
                                ),
                              ),

                              hGap(10),

                              /// Multiplier
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(s.multiplier),
                                    vGap(5),
                                    CustomTextFormField(
                                      controller: item.multiplierController,
                                      textInputType: TextInputType.number,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),        ],
      ),
    );
  }
}
class ShippingRowControllers {
  TextEditingController weightController;
  TextEditingController priceController;

  ShippingRowControllers({
    required this.weightController,
    required this.priceController,
  });
}
class GovernmentShipping {
  String name;
  TextEditingController basePriceController;
  TextEditingController multiplierController;

  GovernmentShipping({
    required this.name,
    required this.basePriceController,
    required this.multiplierController,
  });
}