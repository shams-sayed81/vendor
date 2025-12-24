import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';
import '../data/repos/super_admin_repo.dart';
import '../logic/finance_cubit.dart';
import 'super_admin_layout.dart';

class FinancePayoutsView extends StatelessWidget {
  static const String routeName = '/super_admin_finance';

  const FinancePayoutsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FinanceCubit(SuperAdminRepository())..getFinanceData(),
      child: SuperAdminLayout(
        title: S.of(context).financePayouts,
        currentRoute: 'finance',
        body: BlocBuilder<FinanceCubit, FinanceState>(
          builder: (context, state) {
            if (state is FinanceLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is FinanceLoaded) {
              return SingleChildScrollView(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildStatsRow(context, state),
                    vGap(24),
                    _buildFinancialsTable(context, state),
                    vGap(24),
                    _buildPayoutHistory(context, state),
                  ],
                ),
              );
            } else if (state is FinanceError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildStatsRow(BuildContext context, FinanceLoaded state) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            title: S.of(context).totalPlatformRevenue,
            value: S.of(context).amountWithCurrency(state.totalRevenue.toStringAsFixed(0)),
            valueColor: Colors.green,
          ),
        ),
        hGap(16),
        Expanded(
          child: _buildStatCard(
            title: S.of(context).sellerPayoutsDue,
            value: S.of(context).amountWithCurrency(state.sellerPayoutsDue.toStringAsFixed(0)),
            valueColor: Colors.orange,
          ),
        ),
        hGap(16),
        Expanded(
          child: _buildStatCard(
            title: S.of(context).activeSellers,
            value: state.activeSellers.toString(),
            valueColor: AppColors.black,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required Color valueColor,
  }) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.font14grayRegular.copyWith(fontWeight: FontWeight.bold)),
          vGap(12),
          Text(
            value,
            style: AppTextStyles.font25BlackRegular.copyWith(
              color: valueColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFinancialsTable(BuildContext context, FinanceLoaded state) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(20.w),
            child: Text(
              S.of(context).sellerFinancials,
              style: AppTextStyles.font16BlackBold,
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columnSpacing: 40.w,
              columns: [
                DataColumn(label: Text(S.of(context).seller, style: AppTextStyles.font14grayRegular)),
                DataColumn(label: Text(S.of(context).totalSales, style: AppTextStyles.font14grayRegular)),
                DataColumn(label: Text(S.of(context).platformFee, style: AppTextStyles.font14grayRegular)),
                DataColumn(label: Text(S.of(context).netPayout, style: AppTextStyles.font14grayRegular)),
                DataColumn(label: Text(S.of(context).status, style: AppTextStyles.font14grayRegular)),
                DataColumn(label: Text(S.of(context).action, style: AppTextStyles.font14grayRegular)),
              ],
              rows: state.sellerFinancials.map((financial) {
                return DataRow(cells: [
                  DataCell(
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(financial.name, style: AppTextStyles.font14BlackRegular.copyWith(fontWeight: FontWeight.bold)),
                        Text(financial.email, style: AppTextStyles.font14grayRegular.copyWith(fontSize: 12.sp)),
                      ],
                    ),
                  ),
                  DataCell(Text(S.of(context).amountWithCurrency(financial.totalSales.toStringAsFixed(0)), style: AppTextStyles.font14BlackRegular)),
                  DataCell(Text(S.of(context).amountWithCurrency(financial.platformFee.toStringAsFixed(0)), style: AppTextStyles.font14BlackRegular.copyWith(color: Colors.green))),
                  DataCell(Text(S.of(context).amountWithCurrency(financial.netPayout.toStringAsFixed(0)), style: AppTextStyles.font14BlackRegular.copyWith(color: AppColors.blue, fontWeight: FontWeight.bold))),
                  DataCell(
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: Colors.orange.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: Colors.orange),
                      ),
                      child: Text(S.of(context).pending, style: AppTextStyles.font14grayRegular.copyWith(color: Colors.orange, fontSize: 12.sp)),
                    ),
                  ),
                  DataCell(
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.check_circle_outline, size: 16),
                      label: Text(S.of(context).markAsPaid),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                      ),
                    ),
                  ),
                ]);
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPayoutHistory(BuildContext context, FinanceLoaded state) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(20.w),
            child: Row(
              children: [
                const Icon(Icons.history, color: AppColors.black),
                hGap(8),
                Text(
                  S.of(context).payoutHistory,
                  style: AppTextStyles.font16BlackBold,
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.payoutHistory.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final record = state.payoutHistory[index];
              return ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                title: Text(record.sellerName, style: AppTextStyles.font14BlackRegular.copyWith(fontWeight: FontWeight.bold)),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(record.description, style: AppTextStyles.font14grayRegular),
                    Text(record.date, style: AppTextStyles.font14grayRegular.copyWith(fontSize: 12.sp)),
                  ],
                ),
                trailing: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(S.of(context).amountWithCurrency(record.amount.toStringAsFixed(0)), style: AppTextStyles.font16BlackBold.copyWith(color: Colors.green)),
                    Text('${record.ordersCount} ${S.of(context).orders}', style: AppTextStyles.font14grayRegular.copyWith(fontSize: 12.sp)),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
