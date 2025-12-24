enum OrderStatus {
  newOrder,
  preparing,
  ready,
  onTheWay,
  delivered,
  canceled
}

class OrderModel {
  final String id;
  final DateTime date;
  final double totalPrice;
  final OrderStatus status;
  final List<OrderItemModel> items;

  OrderModel({
    required this.id,
    required this.date,
    required this.totalPrice,
    required this.status,
    required this.items,
  });

  int get itemsCount => items.fold(0, (sum, item) => sum + item.quantity);
}

class OrderItemModel {
  final String productName;
  final String productImage;
  final int quantity;
  final double price;
  final String? brand;
  final String? seller;

  OrderItemModel({
    required this.productName,
    required this.productImage,
    required this.quantity,
    required this.price,
    this.brand,
    this.seller,
  });
}
