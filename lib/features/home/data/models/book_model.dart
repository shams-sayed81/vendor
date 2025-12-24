import '../../../../core/enums/book_category.dart';

class BookModel {

  final String? name;
  final String? imageUrl;
  final String? author;
  final double? rate;
  final double? price;
  final int? pages;
  final String? description;
  final String? publisher;
  final String? format;
  final String? language;
  final int? discount;
  final List<String>? tags;
  final List<String>? formats;
  final List<ReviewModel>? reviews;
  final BookCategory? category;
  final String? pdfUrl;







  BookModel( {
     this.name,
     this.imageUrl,
    this.author,
    this.rate,
     this.price,
    this.pages,
    this.description,
    this.publisher,
    this.discount,
    this.tags,
    this.reviews,
    this.format,
    this.category,
    this.formats,
    this.language,
    this.pdfUrl
  });
}


class ReviewModel {
  final String reviewerName;
  final String comment;
  final double rating;

  ReviewModel({
    required this.reviewerName,
    required this.comment,
    required this.rating,
  });

}