import 'package:ebook/core/cubit/language/language_cubit.dart';
import 'package:ebook/core/theme/app_colors.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:ebook/features/home/data/models/book_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NewArrivalCard extends StatelessWidget {
  final BookModel bookModel;
  final VoidCallback onTap;
  const NewArrivalCard({super.key, required this.bookModel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: InkWell(
        onTap: onTap,
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Stack(
              children: [
                Image.asset(
                  bookModel.imageUrl ?? '',
                  width: double.infinity,
                  height: 300,
                  fit: BoxFit.cover,
                ),

                Positioned.directional(
                  textDirection: context.read<LanguageCubit>().textDirection,
                  top: 8,
                  end: 8,
                  child: Container(
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(14),                  color: AppColors.purple,
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: Text(
                      'New',
                      style: AppTextStyles.font16WhiteBold
                    ),
                  ),
                ),

                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: EdgeInsets.all(8),
                    color: Colors.black.withValues(alpha: 0.5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          bookModel.name ?? '',
                          style: AppTextStyles.font16WhiteRegular
                        ),
                        SizedBox(height: 4),
                        Text(
                          '${bookModel.price} ARB',
                          style: AppTextStyles.font16WhiteRegular.copyWith(color: Colors.green)
                        ),
                      ],
                    ),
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
