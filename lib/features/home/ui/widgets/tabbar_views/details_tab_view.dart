import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../generated/l10n.dart';
import '../../../data/models/book_model.dart';

class DetailsTabView extends StatelessWidget {
  final BookModel bookModel;

  const DetailsTabView({super.key, required this.bookModel});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(s.description, style: AppTextStyles.font20BlackRegular),
        vGap(10),
        Text(
          bookModel.description ?? '',
          style: AppTextStyles.font14grayRegular,
        ),
        vGap(15),
        Text(s.details, style: AppTextStyles.font20BlackRegular),
        vGap(10),
        buildItem(s.publisher, bookModel.publisher??''),
        const Divider(),

        buildItem(s.language, bookModel.tags?.last ??''),
        const Divider(),

        buildItem(s.pages, bookModel.pages.toString()),
        const Divider(),

        buildItem(s.format, bookModel.format??''),
      ],
    );
  }

  Widget buildItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style:AppTextStyles.font14grayRegular.copyWith(fontSize: 16.sp)),
          Text(
            value,
            style: AppTextStyles.font16BlackRegular,
          ),

        ],
      ),
    );
  }
}
