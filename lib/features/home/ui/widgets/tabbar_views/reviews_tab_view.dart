import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/features/home/ui/widgets/tabbar_views/review_card.dart';
import 'package:flutter/material.dart';

import '../../../data/models/book_model.dart';


class ReviewsTabView extends StatelessWidget {
  final BookModel bookModel;

  const ReviewsTabView({
    super.key,
    required this.bookModel,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) => ReviewCard(reviewModel: bookModel.reviews![index]),
      separatorBuilder: (context, index) => vGap(5),
      itemCount: bookModel.reviews?.length ?? 0,
    );
  }
}
