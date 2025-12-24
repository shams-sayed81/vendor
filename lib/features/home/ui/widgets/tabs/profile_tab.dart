import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/helpers/spacing.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../generated/l10n.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildHeader(context),
          Padding(
            padding: EdgeInsets.all(24.w),
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 800) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 2, child: _buildAccountInfo(context)),
                      hGap(24),
                      Expanded(flex: 1, child: _buildSideActions(context)),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      _buildAccountInfo(context),
                      vGap(24),
                      _buildSideActions(context),
                    ],
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final s = S.of(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(32.w),
      decoration: BoxDecoration(
        color: AppColors.teal,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20.r),
          bottomRight: Radius.circular(20.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
            ),
            child: Icon(Icons.person, color: Colors.white, size: 40.sp),
          ),
          hGap(24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    "Customer",
                    style: AppTextStyles.font14WhiteRegular.copyWith(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                vGap(8),
                Text(
                  "John Doe",
                  style: AppTextStyles.font25WhiteRegular.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  s.customerDescription,
                  style: AppTextStyles.font14WhiteRegular.copyWith(
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountInfo(BuildContext context) {
    final s = S.of(context);
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.person_outline, color: AppColors.teal, size: 20.sp),
              hGap(12),
              Text(
                s.accountInformation,
                style: AppTextStyles.font16BlackBold,
              ),
            ],
          ),
          vGap(32),
          _buildInfoRow(
            context,
            icon: Icons.email_outlined,
            iconColor: Colors.blue,
            label: s.emailAddress,
            value: "customer@marketplace.com",
            isVerified: true,
          ),
          vGap(24),
          _buildInfoRow(
            context,
            icon: Icons.badge_outlined,
            iconColor: Colors.purple,
            label: s.accountId,
            value: "user-001",
          ),
          vGap(24),
          _buildInfoRow(
            context,
            icon: Icons.calendar_today_outlined,
            iconColor: Colors.orange,
            label: s.memberSince,
            value: "April 15, 2026",
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
    bool isVerified = false,
  }) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha:0.1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Icon(icon, color: iconColor, size: 20.sp),
        ),
        hGap(20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.font14grayRegular.copyWith(fontSize: 12.sp),
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      value,
                      style: AppTextStyles.font16BlackBold.copyWith(fontSize: 14.sp),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                  if (isVerified) ...[
                    hGap(12),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                      decoration: BoxDecoration(
                        color: Colors.green.withValues(alpha:0.1),
                        borderRadius: BorderRadius.circular(4.r),
                        border: Border.all(color: Colors.green.withValues(alpha:0.3)),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.green, size: 10.sp),
                          hGap(4),
                          Text(
                            S.of(context).verified,
                            style: TextStyle(
                              color: Colors.green,
                              fontSize: 10.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSideActions(BuildContext context) {
    final s = S.of(context);
    return Column(
      children: [
        // Role Card
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.black.withValues(alpha:0.05)),
          ),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: AppColors.teal,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(Icons.person, color: Colors.white, size: 32.sp),
              ),
              vGap(16),
              Text("Customer", style: AppTextStyles.font16BlackBold),
              Text(s.customerAccount, style: AppTextStyles.font14grayRegular.copyWith(fontSize: 12.sp)),
            ],
          ),
        ),
        vGap(16),
        // Quick Actions Card
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.quickActions, style: AppTextStyles.font16BlackBold),
              vGap(16),
              SizedBox(
                width: double.infinity,
                height: 45.h,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.teal,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                    elevation: 0,
                  ),
                  child: Text(s.goToDashboard),
                ),
              ),
              vGap(12),
              SizedBox(
                width: double.infinity,
                height: 45.h,
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.logout, color: Colors.red, size: 18),
                  label: Text(s.signOut, style: const TextStyle(color: Colors.red)),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.redAccent),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                  ),
                ),
              ),
            ],
          ),
        ),
        vGap(16),
        // Security Note Card
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: const Color(0xFFFAF5FF),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.purple.withValues(alpha: 0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.lock_outline, color: Colors.orange, size: 18),
                  hGap(8),
                  Text(
                    s.securityNote,
                    style: TextStyle(
                      color: Colors.purple.shade900,
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
              vGap(12),
              Text(
                s.securityNoteContent,
                style: TextStyle(
                  color: Colors.purple.shade700,
                  fontSize: 11.sp,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
