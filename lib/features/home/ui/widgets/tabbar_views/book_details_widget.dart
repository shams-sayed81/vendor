import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../../../../../core/helpers/spacing.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/book_model.dart';

class BookDetailsWidget extends StatelessWidget {
  final BookModel bookModel;

  const BookDetailsWidget({super.key, required this.bookModel});

  @override
  Widget build(BuildContext context) {
    final s=S.of(context);
    return  Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Image.asset(
            bookModel.imageUrl ?? '',
            width: 100.w,
            height: 150.h,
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
              Row(
                children: [
                  Text(
                    '${bookModel.rate.toString()} ⭐',
                    style: AppTextStyles.font16BlackBold,
                  ),
                  hGap(10),
                  Text(
                    '• ${bookModel.pages.toString()} ${s.pages}',
                    style: AppTextStyles.font14grayRegular.copyWith(
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              ),
              vGap(10),
              Text(
                '${bookModel.price.toString()} ARD',
                style: AppTextStyles.font16BlackRegular.copyWith(
                  color: Colors.green,
                ),
              ),
              vGap(10),
              Row(
                children:
                bookModel.tags
                    ?.map(
                      (tag) => Container(
                    padding: EdgeInsets.all(5),
                    margin: EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      color: getContainerColor(tag),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: getTagColor(
                          tag,
                        ).withValues(alpha: 0.3),
                      ),
                    ),

                    child: Text(
                      tag,
                      style: AppTextStyles.font14grayRegular
                          .copyWith(color: getTagColor(tag)),
                    ),
                  ),
                )
                    .toList() ??
                    [],
              ),
            ],
          ),
        ),
      ],
    );
  }


  Color getTagColor(String tag) {
    switch (tag.toLowerCase()) {
      case 'pdf':
        return Colors.red;
      case 'epub':
        return Colors.deepPurple;
      default:
        return Colors.black;
    }
  }

  Color getContainerColor(String tag) {
    switch (tag.toLowerCase()) {
      case 'pdf':
        return Colors.red.shade50;
      case 'epub':
        return Colors.deepPurple.shade50;
      default:
        return Colors.white;
    }
  }

}
