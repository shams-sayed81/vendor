import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../generated/l10n.dart';

class FavoriteAppBar extends StatefulWidget implements PreferredSizeWidget {
   final bool isFav;
   final VoidCallback onFavTap;
   const FavoriteAppBar({super.key, required this.isFav, required this.onFavTap});

  @override
  State<FavoriteAppBar> createState() => _FavoriteAppBarState();

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight((70));
}

class _FavoriteAppBarState extends State<FavoriteAppBar> {
  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return AppBar(
      centerTitle: true,
      actions: [
        IconButton(
          onPressed: () {
             widget.onFavTap();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    Icon(Icons.check_circle, color: AppColors.black),
                    hGap(10),
                    Text(
                      widget.isFav  ? s.add_to_library : s.removed_from_library,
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
          icon: Icon(
            widget.isFav  ? Icons.check : Icons.add,
            color: widget.isFav  ? Colors.red : AppColors.black,
            size: 25.sp,
          ),
        ),
      ],
      backgroundColor: Colors.white,
      elevation: 0,
      shape: Border(bottom: BorderSide(color: Colors.grey.shade400, width: 1)),
      title: Text(s.book_details, style: AppTextStyles.font16BlackRegular),
    );
  }
}
