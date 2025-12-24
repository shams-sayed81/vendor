import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/widgets/custom_button.dart';
import 'package:ebook/features/admin_dashboard/ui/admin_layout.dart';
import 'package:ebook/features/admin_dashboard/ui/widgets/product_card.dart';
import 'package:ebook/features/admin_dashboard/ui/add_edit_product_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../generated/l10n.dart';
import '../logic/product_cubit.dart';

class ProductsView extends StatelessWidget {
  const ProductsView({super.key});

  static const String routeName = '/admin_products';

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return BlocProvider(
      create: (_) => ProductsCubit()..getProducts(),
      child: AdminLayout(
        body: BlocBuilder<ProductsCubit, ProductState>(
          builder: (context, state) {
            if (state is ProductsLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is ProductsSuccess) {
              final products = state.products;
              final cubit = context.read<ProductsCubit>();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  statsRow(cubit, context),
                  vGap(10),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CustomButton(
                      width: 150.w,
                      text: s.addProduct,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BlocProvider.value(
                              value: cubit,
                              child: const AddEditProductView(),
                            ),
                          ),
                        ).then((_) => cubit.getProducts());
                      },
                    ),
                  ),
                  Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.all(20),
                      itemCount: products.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 20,
                        childAspectRatio: 0.6,
                      ),
                      itemBuilder: (context, index) {
                        return AdminProductCard(product: products[index]);
                      },
                    ),
                  ),
                ],
              );
            }

            return const SizedBox();
          },
        ),
        currentRoute: 'products',
        title: s.products,
      ),
    );
  }

  Widget _statCard(String title, int count) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(3.0),
        child: Container(
          padding: EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(color: Colors.grey)),
                  SizedBox(height: 5),
                  Text(
                    "$count",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Icon(Icons.bar_chart),
            ],
          ),
        ),
      ),
    );
  }

  Widget statsRow(ProductsCubit cubit, BuildContext context) {
    final s = S.of(context);
    return Row(
      children: [
        _statCard(s.active, cubit.activeProducts.length),
        SizedBox(width: 10),
        _statCard(s.hidden, cubit.hiddenProducts.length),
        SizedBox(width: 10),
        _statCard(s.outOfStock, cubit.outOfStockProducts.length),
      ],
    );
  }
}
