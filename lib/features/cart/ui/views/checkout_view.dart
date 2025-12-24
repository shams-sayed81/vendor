import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';
import '../../logic/cart_cubit.dart';
import '../../logic/cart_state.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  static const String routeName = '/checkout';

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  String _selectedPaymentMethod = 'cod';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => context.pop(),
        ),
        title: Text(
          S.of(context).checkout,
          style: AppTextStyles.font20BlackRegular.copyWith(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is! CartLoaded) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildShippingInformation(context),
                vGap(20),
                _buildPaymentMethod(context),
                vGap(20),
                _buildOrderSummary(context, state),
                vGap(24),
                _buildConfirmButton(context),
                vGap(32),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildShippingInformation(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.black.withValues(alpha:0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.location_on_outlined, color: AppColors.blue, size: 20.sp),
              hGap(8),
              Text(
                S.of(context).shipping_information,
                style: AppTextStyles.font16BlackBold,
              ),
            ],
          ),
          vGap(20),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  label: S.of(context).fullNameEn,
                  hint: S.of(context).nameHint, // Localized hint could be better
                ),
              ),
              hGap(12),
              Expanded(
                child: _buildTextField(
                  label: S.of(context).phone_number,
                  hint: "01012345678",
                ),
              ),
            ],
          ),
          vGap(16),
          _buildTextField(
            label: S.of(context).address,
            hint: S.of(context).enter_address,
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({required String label, required String hint, int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.font14grayRegular.copyWith(fontSize: 12.sp),
        ),
        vGap(8),
        TextField(
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.black26, fontSize: 14.sp),
            filled: true,
            fillColor: const Color(0xFFFBFBFB),
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.black.withValues(alpha:0.05)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.black.withValues(alpha:0.05)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: AppColors.blue),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentMethod(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.black.withValues(alpha:0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.payment_outlined, color: AppColors.blue, size: 20.sp),
              hGap(8),
              Text(
                S.of(context).payment_method,
                style: AppTextStyles.font16BlackBold,
              ),
            ],
          ),
          vGap(20),
          _buildPaymentOption(
            id: 'cod',
            title: S.of(context).cash_on_delivery,
            subtitle: S.of(context).pay_when_receive,
            icon: Icons.money,
            isEnabled: true,
          ),
          vGap(12),
          _buildPaymentOption(
            id: 'credit',
            title: S.of(context).creditCard,
            subtitle: S.of(context).credit_card_coming,
            icon: Icons.credit_card,
            isEnabled: false,
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOption({
    required String id,
    required String title,
    required String subtitle,
    required IconData icon,
    bool isEnabled = true,
  }) {
    final isSelected = _selectedPaymentMethod == id;

    return GestureDetector(
      onTap: isEnabled ? () => setState(() => _selectedPaymentMethod = id) : null,
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: isEnabled ? Colors.white : Colors.grey.withValues(alpha:0.05),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? AppColors.blue : Colors.black.withValues(alpha:0.05),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.blue : Colors.grey.withValues(alpha:0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                color: isSelected ? Colors.white : Colors.grey,
                size: 16.sp,
              ),
            ),
            hGap(16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.font14BlackRegular.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isEnabled ? Colors.black : Colors.grey,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: AppTextStyles.font14grayRegular.copyWith(
                      fontSize: 12.sp,
                      color: isEnabled ? Colors.grey : Colors.grey.shade400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderSummary(BuildContext context, CartLoaded state) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.black.withValues(alpha:0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).order_summary,
            style: AppTextStyles.font16BlackBold,
          ),
          vGap(16),
          // ITEM LIST
          ...state.items.map((item) => Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: Image.network(
                    item.productImage,
                    width: 50.w,
                    height: 50.w,
                    fit: BoxFit.cover,
                  ),
                ),
                hGap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.productName,
                        style: AppTextStyles.font14BlackRegular.copyWith(fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        "${S.of(context).quantityPrefix} ${item.quantity}",
                        style: TextStyle(color: Colors.grey, fontSize: 12.sp),
                      ),
                      Text(
                        "EG${item.price.toStringAsFixed(2)}",
                        style: TextStyle(color: AppColors.blue, fontSize: 12.sp, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )),
          const Divider(),
          vGap(12),
          _summaryRow(S.of(context).subtotal, state.subtotal),
          vGap(8),
          _summaryRow(S.of(context).platformFee, state.platformFee),
          vGap(12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                S.of(context).total,
                style: AppTextStyles.font16BlackBold,
              ),
              Text(
                "EG${state.total.toStringAsFixed(2)}",
                style: AppTextStyles.font16BlackBold.copyWith(color: AppColors.blue),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, double value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.font14grayRegular),
        Text("EG${value.toStringAsFixed(2)}", style: AppTextStyles.font14BlackRegular.copyWith(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildConfirmButton(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 52.h,
          child: ElevatedButton(
            onPressed: () {
              // Confirm logic
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF00BFA5), // Match the green in image
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              elevation: 0,
            ),
            child: Text(
              S.of(context).confirm_order,
              style: AppTextStyles.font16WhiteBold,
            ),
          ),
        ),
        vGap(12),
        Text(
          S.of(context).billing_disclaimer,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey, fontSize: 10.sp),
        ),
      ],
    );
  }
}
