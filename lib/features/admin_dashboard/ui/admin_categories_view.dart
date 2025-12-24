import 'package:ebook/core/widgets/custom_button.dart';
import 'package:ebook/features/admin_dashboard/ui/admin_layout.dart';
import 'package:ebook/features/admin_dashboard/ui/widgets/add_category_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../generated/l10n.dart';
import '../logic/categories/categories_cubit.dart';
import '../logic/categories/categories_state.dart';
import 'widgets/categories/category_card.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});
  static const String routeName = '/admin_categories';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CategoriesCubit()..fetchCategories(),
      child: const _CategoriesBody(),
    );
  }
}

class _CategoriesBody extends StatelessWidget {
  const _CategoriesBody();

  @override
  Widget build(BuildContext context) {
    return AdminLayout(
      body: Padding(
        padding: EdgeInsets.all(16.r),
        child: BlocListener<CategoriesCubit, CategoriesState>(
          listener: (context, state) {
            // Loading for actions
            if (state is CategoryActionLoading) {
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) =>
                    const Center(child: CircularProgressIndicator()),
              );
            } else {
              // close loading if open
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            }
          },
          child: BlocBuilder<CategoriesCubit, CategoriesState>(
            builder: (context, state) {
              final s= S.of(context);

              if (state is CategoriesLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              // 🔴 Error
              if (state is CategoriesError) {
                return Center(child: Text(state.message));
              }

              // 🟢 Success
              if (state is CategoriesLoaded) {
                final categories = state.categories;

                if (categories.isEmpty) {
                  return const Center(child: Text('No categories yet'));
                }

                return Column(
                  children: [
                    CustomButton(
                      text: s.add_category,
                      onPressed: () => showAddCategoryDialog(context),
                    ),
                    Expanded(
                      child: ListView.separated(
                        itemCount: categories.length,
                        separatorBuilder: (_, __) => SizedBox(height: 12.h),
                        itemBuilder: (context, index) {
                          final category = categories[index];

                          return AdminCategoryCard(
                            category: category,
                            onToggleVisibility: category.isShared
                                ? null
                                : () {
                                    context
                                        .read<CategoriesCubit>()
                                        .toggleVisibility(category.id);
                                  },
                          );
                        },
                      ),
                    ),
                  ],
                );
              }

              return const SizedBox();
            },
          ),
        ),
      ),
      currentRoute: 'categories',
      title: 'Categories',
    );
  }
}
