import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:ebook/features/home/data/models/book_model.dart';
import 'package:flutter/material.dart';

class FeaturedBookCard extends StatelessWidget {
  final BookModel bookModel;
  final VoidCallback onTap;
  const FeaturedBookCard({super.key, required this.bookModel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 350,
      child: InkWell(
        onTap: onTap,
        child: Card(

          color: AppColors.white,
          elevation: 5,
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    bookModel.imageUrl??'',
                    width: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                hGap(10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(bookModel.name??'', style: AppTextStyles.font20BlackRegular, maxLines: 3,),
                      Text(bookModel.author??'', style: AppTextStyles.font16BlackRegular),
                      Text('${bookModel.rate.toString()} ⭐', style: AppTextStyles.font16BlackBold),
                      Text('${bookModel.price.toString()} ARD',  style: AppTextStyles.font16BlackBold.copyWith(color: Colors.green)),
                    ],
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
