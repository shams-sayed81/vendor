import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../data/models/category_model.dart';
import '../../logic/categories/categories_cubit.dart';

Future<void> showAddCategoryDialog(BuildContext context) {
  return showDialog(
    context: context,
    builder: (_) {
      return const _AddCategoryDialog();
    },
  );
}

class _AddCategoryDialog extends StatefulWidget {
  const _AddCategoryDialog();

  @override
  State<_AddCategoryDialog> createState() => _AddCategoryDialogState();
}

class _AddCategoryDialogState extends State<_AddCategoryDialog> {
  String selectedIcon = '';

  final nameEnController = TextEditingController();
  final nameArController = TextEditingController();
  final descEnController = TextEditingController();
  final descArController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      child: SingleChildScrollView(
        child: Container(
          width: 500.w,
          padding: EdgeInsets.all(20.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// ❌ Close
              Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close),
                ),
              ),

              /// 🔵 Icon
              Center(
                child: Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha:0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.folder_open, color: Colors.blue),
                ),
              ),

              SizedBox(height: 12.h),

              /// 🔹 Title
              Center(
                child: Text(
                  "Add New Category",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(height: 20.h),

              /// 🔹 Choose Icon
              Text(
                "Choose Icon",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),

              SizedBox(height: 10.h),

              Wrap(
                spacing: 10.w,
                runSpacing: 10.h,
                children: [
                  _iconItem("Laptop", "💻"),
                  _iconItem("Monitor", "🖥️"),
                  _iconItem("Headphones", "🎧"),
                  _iconItem("Keyboard", "⌨️"),
                  _iconItem("Wrench", "🔧"),
                  _iconItem("Drill", "🔌"),
                ],
              ),

              SizedBox(height: 20.h),

              /// 🔹 Names
              Text(
                "Category Names",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),

              SizedBox(height: 10.h),

              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: nameEnController,
                      decoration: const InputDecoration(
                        hintText: "English Name",
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: TextField(
                      controller: nameArController,
                      decoration: const InputDecoration(
                        hintText: "Arabic Name",
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20.h),

              /// 🔹 Description
              Text(
                "Description",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),

              SizedBox(height: 10.h),

              TextField(
                controller: descEnController,
                maxLines: 2,
                decoration: const InputDecoration(
                  hintText: "English Description",
                ),
              ),

              SizedBox(height: 10.h),

              TextField(
                controller: descArController,
                maxLines: 2,
                decoration: const InputDecoration(
                  hintText: "Arabic Description",
                ),
              ),

              SizedBox(height: 20.h),

              /// 🔹 Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel"),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        _addCategory(context);
                      },
                      child: const Text("Add"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ✅ ICON ITEM
  Widget _iconItem(String value, String emoji) {
    final isSelected = selectedIcon == value;

    return InkWell(
      onTap: () {
        setState(() {
          selectedIcon = value;
        });
      },
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue.withValues(alpha:0.1) : Colors.white,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey.shade300,
            width: 2,
          ),
        ),
        child: Text(emoji, style: TextStyle(fontSize: 20.sp)),
      ),
    );
  }

  /// 🔥 ADD CATEGORY
  void _addCategory(BuildContext context) {
    if (selectedIcon.isEmpty ||
        nameEnController.text.isEmpty ||
        nameArController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all required fields")),
      );
      return;
    }

    final newCategory = CategoryModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      nameEn: nameEnController.text,
      nameAr: nameArController.text,
      descriptionEn: descEnController.text,
      descriptionAr: descArController.text,
      icon: selectedIcon,
      isVisible: true,
      isShared: false,
      ownerId: 'admin1',
    );

    context.read<CategoriesCubit>().addCategory(newCategory);

    Navigator.pop(context);
  }
}
