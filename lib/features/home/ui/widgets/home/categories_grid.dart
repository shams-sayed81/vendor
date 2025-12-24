import 'package:ebook/core/enums/book_category_ext.dart';
import 'package:ebook/features/home/ui/widgets/manager/bottom_nav_bar_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/enums/book_category.dart';
import '../../../manager/home_cubit.dart';
import 'category_card.dart';

class CategoriesGrid extends StatelessWidget {
  const CategoriesGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = BookCategory.values;

    return GridView.builder(
      itemCount: categories.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1,
      ),
      itemBuilder: (context, index) {
        final category = categories[index];

        return CategoryCard(
          image: category.icon,
          category: category.title(context),
          color: category.color,
          onPressed: () {
            context.read<BottomNavBarCubit>().changeIndex(1);

           // context.read<HomeCubit>().toggleCategory(category);
          },
        );
      },
    );
  }
}
