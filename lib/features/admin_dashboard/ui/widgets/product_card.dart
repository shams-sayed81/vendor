import 'package:ebook/features/admin_dashboard/logic/product_cubit.dart';
import 'package:ebook/features/admin_dashboard/ui/add_edit_product_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../generated/l10n.dart';
import '../../data/models/product_model.dart';

class AdminProductCard extends StatelessWidget {
  final ProductModel product;

  const AdminProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final isHidden = product.isHidden;
    final isLowStock = product.stockQuantity <= product.lowStockWarning && product.stockQuantity > 0;
    final isOutOfStock = product.stockQuantity == 0;
    final isArabic = Intl.getCurrentLocale() == 'ar';
    final title = isArabic ? product.titleAr : product.titleEn;
    final cubit = context.read<ProductsCubit>();

    return Opacity(
      opacity: isHidden ? 0.6 : 1,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: isHidden ? Colors.red.withValues(alpha: 0.05) : Colors.white,
          border: isHidden ? Border.all(color: Colors.red.withValues(alpha: 0.3)) : null,
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.network(
                    product.image ?? 'https://via.placeholder.com/150',
                    height: 140,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                if (isHidden)
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(8)),
                      child: Text(S.of(context).hidden, style: const TextStyle(color: Colors.white, fontSize: 12)),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 6),
                  Text(S.of(context).amountWithCurrency(product.sellingPrice.toStringAsFixed(0))),
                  const SizedBox(height: 10),
                  if (isOutOfStock)
                    _status(S.of(context).outOfStock, Colors.red)
                  else if (isLowStock)
                    _status(S.of(context).lowStock, Colors.orange),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BlocProvider.value(
                                  value: cubit,
                                  child: AddEditProductView(product: product),
                                ),
                              ),
                            ).then((_) => cubit.getProducts());
                          },
                          icon: const Icon(Icons.edit, size: 16),
                          label: Text(S.of(context).edit),
                        ),
                      ),
                      const SizedBox(width: 10),
                      IconButton(
                        onPressed: () {
                          context.read<ProductsCubit>().deleteProduct(product.id);
                        },
                        icon: const Icon(Icons.delete, color: Colors.red),
                      )
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _status(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
      child: Text(text, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w500)),
    );
  }
}