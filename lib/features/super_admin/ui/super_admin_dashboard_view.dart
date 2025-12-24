import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';
import '../data/repos/super_admin_repo.dart';
import '../logic/super_admin_cubit.dart';
import 'super_admin_layout.dart';

class SuperAdminDashboardView extends StatelessWidget {
  static const String routeName = '/super_admin_dashboard';

  const SuperAdminDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SuperAdminCubit(SuperAdminRepository())..getPlatformStats(),
      child: SuperAdminLayout(
        title: S.of(context).dashboard,
        currentRoute: routeName,
        body: BlocBuilder<SuperAdminCubit, SuperAdminState>(
          builder: (context, state) {
            if (state is SuperAdminLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is SuperAdminLoaded) {
              return SingleChildScrollView(
                padding: EdgeInsets.all(20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeaderBanner(context, state),
                    vGap(24),
                    _buildStatsRow(context, state),
                    vGap(24),
                    _buildPieChart(context, state),
                    vGap(10),
                    _buildLineChart(context, state),
                    vGap(24),
                    _buildSellerPerformanceChart(context, state),
                  ],
                ),
              );
            } else if (state is SuperAdminError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildHeaderBanner(BuildContext context, SuperAdminLoaded state) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF131921), Color(0xFF232F3E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.workspace_premium, color: Colors.orange, size: 16),
                    hGap(8),
                    Text(S.of(context).fullAccess, style: AppTextStyles.font14WhiteRegular.copyWith(fontSize: 10.sp)),
                  ],
                ),
              ),
              vGap(12),
              Text(S.of(context).superAdminDashboard, style: AppTextStyles.font16WhiteBold),
              Text(S.of(context).fullControlPlatform, style: AppTextStyles.font14WhiteRegular.copyWith(color: Colors.white70)),
            ],
          ),
          Column(
            children: [
              _buildLargeStatBadge(
                S.of(context).amountWithCurrency(state.stats.platformFees),
                S.of(context).totalRevenue,
              ),
              vGap(16),
              _buildLargeStatBadge(
                S.of(context).percentWithPlus(15),
                S.of(context).totalSales,
                isGreen: true,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLargeStatBadge(String value, String label, {bool isGreen = false}) {
    return Container(
      padding: EdgeInsets.all(5.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        children: [
          Text(value, style: AppTextStyles.font20WhiteRegular.copyWith(fontWeight: FontWeight.bold, color: isGreen ? Colors.greenAccent : Colors.white)),
          Text(label, style: AppTextStyles.font14grayRegular.copyWith(fontSize: 10.sp, color: Colors.white60)),
        ],
      ),
    );
  }

  Widget _buildStatsRow(BuildContext context, SuperAdminLoaded state) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildStatCard(context, S.of(context).gmv, S.of(context).amountWithCurrency(state.stats.gmv), S.of(context).totalGoodsValue, Icons.attach_money, Colors.blue),
          hGap(16),
          _buildStatCard(context, S.of(context).platformFees, S.of(context).amountWithCurrency(state.stats.platformFees), S.of(context).percentage(5), Icons.show_chart, Colors.purple),
          hGap(16),
          _buildStatCard(context, S.of(context).sellerBalance, S.of(context).amountWithCurrency(state.stats.sellerBalance), S.of(context).pending, Icons.account_balance_wallet, Colors.orange),
          hGap(16),
          _buildStatCard(context, S.of(context).orders, state.stats.totalOrders.toString(), S.of(context).totalSales, Icons.shopping_bag, Colors.green),
          hGap(16),
          _buildStatCard(context, S.of(context).totalProducts, state.stats.totalProducts.toString(), S.of(context).inPlatform, Icons.inventory_2, Colors.teal),
        ],
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String title, String value, String subtitle, IconData icon, Color color) {
    return Container(
      width: 180.w,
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(subtitle, style: AppTextStyles.font14grayRegular.copyWith(fontSize: 10.sp, color: color)),
                  Text(title, style: AppTextStyles.font14grayRegular.copyWith(fontWeight: FontWeight.bold)),
                ],
              ),
              Icon(icon, color: color, size: 24),
            ],
          ),
          vGap(12),
          Text(value, style: AppTextStyles.font20BlackRegular.copyWith(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildPieChart(BuildContext context, SuperAdminLoaded state) {
    final colors = [Colors.teal, Colors.orange, Colors.green, Colors.blue, Colors.purple];
    int colorIndex = 0;

    return Container(
      padding: EdgeInsets.all(20.w),
      height: 400.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(S.of(context).salesDistribution, style: AppTextStyles.font16BlackBold),
          vGap(20),
          Expanded(
            child: PieChart(
              PieChartData(
                sectionsSpace: 0,
                centerSpaceRadius: 40,
                sections: state.stats.salesDistribution.entries.map((entry) {
                  final color = colors[colorIndex % colors.length];
                  colorIndex++;
                  final totalValue = state.stats.salesDistribution.values.fold(0.0, (sum, val) => sum + val);
                  final percentage = (entry.value / totalValue * 100).toStringAsFixed(0);
                  return PieChartSectionData(
                    color: color,
                    value: entry.value,
                    title: '$percentage%',
                    radius: 60,
                    titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  );
                }).toList(),
              ),
            ),
          ),
          vGap(20),
          _buildLegend(context, state, colors),
        ],
      ),
    );
  }

  Widget _buildLegend(BuildContext context, SuperAdminLoaded state, List<Color> colors) {
    int colorIndex = 0;
    return Column(
      children: state.stats.salesDistribution.entries.map((entry) {
        final color = colors[colorIndex % colors.length];
        colorIndex++;
        return Padding(
          padding: EdgeInsets.only(bottom: 8.h),
          child: _buildLegendItem(color, S.of(context).sellerNameWithAmount(entry.key, entry.value.toStringAsFixed(0))),
        );
      }).toList(),
    );
  }

  Widget _buildLegendItem(Color color, String text) {
    return Row(
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        hGap(8),
        Text(text, style: AppTextStyles.font14grayRegular.copyWith(fontSize: 10.sp)),
      ],
    );
  }

  Widget _buildLineChart(BuildContext context, SuperAdminLoaded state) {
    return Container(
      padding: EdgeInsets.all(20.w),
      height: 400.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(S.of(context).revenueTrend, style: AppTextStyles.font16BlackBold),
              const Icon(Icons.show_chart, color: Colors.blue),
            ],
          ),
          vGap(20),
          Expanded(
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: true, drawVerticalLine: false),
                titlesData: const FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                    ),
                  ),
                  rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: state.stats.revenueTrend
                        .asMap()
                        .entries
                        .map((entry) => FlSpot(entry.key.toDouble(), entry.value.value))
                        .toList(),
                    isCurved: true,
                    color: Colors.blue,
                    barWidth: 3,
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(show: true, color: Colors.blue.withValues(alpha: 0.1)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSellerPerformanceChart(BuildContext context, SuperAdminLoaded state) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.people, color: Colors.purple),
              hGap(8),
              Text(S.of(context).sellerPerformance, style: AppTextStyles.font16BlackBold),
            ],
          ),
          vGap(20),
          SizedBox(
            height: 250.h,
            child: BarChart(
              BarChartData(
                borderData: FlBorderData(show: false),
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(
                  topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40)),
                ),
                barGroups: state.stats.sellerPerformance
                    .asMap()
                    .entries
                    .map((entry) => BarChartGroupData(
                          x: entry.key,
                          barRods: [
                            BarChartRodData(
                              toY: entry.value.sales,
                              color: Colors.teal,
                              width: 40,
                              borderRadius: BorderRadius.circular(4.r),
                            )
                          ],
                        ))
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
