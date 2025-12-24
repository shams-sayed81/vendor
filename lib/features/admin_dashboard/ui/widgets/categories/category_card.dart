
import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:ebook/features/admin_dashboard/data/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdminCategoryCard extends StatelessWidget {
  final CategoryModel category;
  final VoidCallback? onToggleVisibility;

  const AdminCategoryCard({
    super.key,
    required this.category,
    this.onToggleVisibility,
  });

  @override
  Widget build(BuildContext context) {
    final bool isAr = Localizations.localeOf(context).languageCode == 'ar';
    final String name = isAr ? category.nameAr : category.nameEn;
    final String description = isAr ? category.descriptionAr : category.descriptionEn;

    return Container(
      width: 320.w,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.blue.withValues(alpha:0.1), width: 1.5),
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
          Row(
            children: [
              _buildIcon(category.icon),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: AppTextStyles.font16BlackBold,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4.h),
                    _buildStatusBadge(),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            description,
            style: AppTextStyles.font14grayRegular.copyWith(fontSize: 12.sp),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (category.isShared) ...[
            SizedBox(height: 8.h),
            Text(
              isAr ? 'يمكنك استخدام هذه الفئة' : 'You can use this category',
              style: AppTextStyles.font14grayRegular.copyWith(fontStyle: FontStyle.italic),
            ),
          ],
          if (!category.isShared) ...[
            SizedBox(height: 16.h),
            _buildActionButton(context, isAr),
          ],
        ],
      ),
    );
  }

  Widget _buildIcon(String iconName) {
    // Map string names to actual icons/emojis
    Widget iconWidget;
    switch (iconName) {
      case 'Laptop':
        iconWidget = const Text('💻', style: TextStyle(fontSize: 24));
        break;
      case 'Monitor':
        iconWidget = const Text('🖥️', style: TextStyle(fontSize: 24));
        break;
      case 'Headphones':
        iconWidget = const Text('🎧', style: TextStyle(fontSize: 24));
        break;
      case 'Keyboard':
        iconWidget = const Text('⌨️', style: TextStyle(fontSize: 24));
        break;
      case 'Wrench':
        iconWidget = const Text('🔧', style: TextStyle(fontSize: 24));
        break;
      case 'Drill':
        iconWidget = const Text('🔌', style: TextStyle(fontSize: 24));
        break;
      default:
        iconWidget = const Icon(Icons.category_outlined, size: 24);
    }

    return Container(
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha:0.05),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: iconWidget,
    );
  }

  Widget _buildStatusBadge() {
    if (category.isShared) {
      return _Badge(
        label: 'Shared',
        color: Colors.grey.shade400,
        textColor: Colors.white,
      );
    }

    return _Badge(
      label: category.isVisible ? 'Visible' : 'Hidden',
      color: category.isVisible ? Colors.blue.shade400 : Colors.orange.shade400,
      textColor: Colors.white,
    );
  }

  Widget _buildActionButton(BuildContext context, bool isAr) {
    return InkWell(
      onTap: onToggleVisibility,
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 8.h),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black.withValues(alpha:0.5)),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              category.isVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined,
              size: 16.r,
            ),
            SizedBox(width: 8.w),
            Text(
              category.isVisible 
                ? (isAr ? 'إخفاء' : 'Hide') 
                : (isAr ? 'إظهار' : 'Show'),
              style: AppTextStyles.font14BlackRegular.copyWith(fontSize: 13.sp),
            ),
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;
  final Color textColor;

  const _Badge({
    required this.label,
    required this.color,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 10.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

