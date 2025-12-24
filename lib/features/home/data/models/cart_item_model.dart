import 'book_model.dart';

class CartItemModel {
  final BookModel book;
  final int quantity;

  CartItemModel({
    required this.book,
    required this.quantity,
  });

  double get itemPrice => book.price ?? 0;

  double get discountPercent => (book.discount ?? 0) / 100;

  double get totalDiscount => itemPrice * quantity * discountPercent;

  double get totalPrice => itemPrice * quantity - totalDiscount;

  CartItemModel copyWith({
    BookModel? book,
    int? quantity,
  }) {
    return CartItemModel(
      book: book ?? this.book,
      quantity: quantity ?? this.quantity,
    );
  }
}
