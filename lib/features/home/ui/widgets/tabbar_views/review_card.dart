import 'package:ebook/core/helpers/spacing.dart';
import 'package:ebook/core/theme/app_text_styles.dart';
import 'package:ebook/core/widgets/star_rating.dart';
import 'package:flutter/material.dart';

import '../../../data/models/book_model.dart';

class ReviewCard extends StatelessWidget {
  final ReviewModel reviewModel;

  const ReviewCard({super.key, required this.reviewModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                reviewModel.reviewerName,
                style: AppTextStyles.font16BlackRegular,
              ),
              StarRating(rating: reviewModel.rating),
            ],
          ),

          vGap(10),
          Text(
            reviewModel.comment,
            style: AppTextStyles.font14grayRegular,
            maxLines: 3,
          ),
        ],
      ),
    );
  }
}
