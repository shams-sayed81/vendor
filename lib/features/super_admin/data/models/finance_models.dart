class SellerFinancial {
  final String name;
  final String email;
  final double totalSales;
  final double platformFee;
  final double netPayout;
  final String status;

  SellerFinancial({
    required this.name,
    required this.email,
    required this.totalSales,
    required this.platformFee,
    required this.netPayout,
    required this.status,
  });
}

class PayoutRecord {
  final String sellerName;
  final String date;
  final String description;
  final double amount;
  final int ordersCount;

  PayoutRecord({
    required this.sellerName,
    required this.date,
    required this.description,
    required this.amount,
    required this.ordersCount,
  });
}
