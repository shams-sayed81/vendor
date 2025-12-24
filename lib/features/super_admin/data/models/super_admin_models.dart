class PlatformStats {
  final double gmv;
  final double platformFees;
  final double sellerBalance;
  final int totalOrders;
  final int totalProducts;
  final List<ChartDataPoint> revenueTrend;
  final Map<String, double> salesDistribution;
  final List<SellerPerformance> sellerPerformance;

  PlatformStats({
    required this.gmv,
    required this.platformFees,
    required this.sellerBalance,
    required this.totalOrders,
    required this.totalProducts,
    required this.revenueTrend,
    required this.salesDistribution,
    required this.sellerPerformance,
  });
}

class ChartDataPoint {
  final String month;
  final double value;
  ChartDataPoint(this.month, this.value);
}

class SellerPerformance {
  final String name;
  final double sales;
  SellerPerformance(this.name, this.sales);
}

class SellerModel {
  final String id;
  final String name;
  final String email;
  final int productsCount;
  final double totalSales;
  final double commissionRate;
  final bool isActive;

  SellerModel({
    required this.id,
    required this.name,
    required this.email,
    required this.productsCount,
    required this.totalSales,
    required this.commissionRate,
    this.isActive = true,
  });

  double get platformFee => totalSales * (commissionRate / 100);
  double get netPayout => totalSales - platformFee;
}

class SuperAdminOrderModel {
  final String id;
  final String date;
  final String status;
  final bool isJoint;
  final double amount;
  final double platformFee;
  final List<String> sellers;
  final Map<String, String>? sellerStatus;

  SuperAdminOrderModel({
    required this.id,
    required this.date,
    required this.status,
    required this.isJoint,
    required this.amount,
    required this.platformFee,
    required this.sellers,
    this.sellerStatus,
  });
}
