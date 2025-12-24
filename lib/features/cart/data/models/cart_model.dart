class CartItemModel {
  final int id;
  final String productName;
  final String productImage;
  final double price;
  final int quantity;
  final String? sellerName;

  CartItemModel({
    required this.id,
    required this.productName,
    required this.productImage,
    required this.price,
    required this.quantity,
    this.sellerName,
  });

  double get totalPrice => price * quantity;

  CartItemModel copyWith({
    int? id,
    String? productName,
    String? productImage,
    double? price,
    int? quantity,
    String? sellerName,
  }) {
    return CartItemModel(
      id: id ?? this.id,
      productName: productName ?? this.productName,
      productImage: productImage ?? this.productImage,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      sellerName: sellerName ?? this.sellerName,
    );
  }
}
