import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:ebook/features/home/data/models/book_model.dart';
import 'package:flutter/material.dart';

class BestSellerCard extends StatelessWidget {
  final BookModel bookModel;
  final int index;
  final VoidCallback onTap;
  const BestSellerCard({
    super.key,
    required this.bookModel,
    required this.index, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: InkWell(
        onTap: onTap,
        child: Card(
          elevation: 2,
          color: AppColors.white,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(
                  height: 150,
                  child: Center(
                    child: Text(
                      '# $index',
                      style: AppTextStyles.font14grayRegular,
                    ),
                  ),
                ),
                hGap(10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    bookModel.imageUrl ?? '',
                    width: 100,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
                hGap(10),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bookModel.name ?? '',
                        style: AppTextStyles.font20BlackRegular,
                        maxLines: 3,
                      ),
                      Text(
                        bookModel.author ?? '',
                        style: AppTextStyles.font16BlackRegular,
                      ),
                      Text(
                        '${bookModel.rate.toString()} ⭐',
                        style: AppTextStyles.font16BlackBold,
                      ),
                    ],
                  ),
                ),
                Text(
                  '${bookModel.price.toString()} ARD',
                  style: AppTextStyles.font16BlackBold.copyWith(
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
