import '../models/super_admin_models.dart';
import '../models/finance_models.dart';

class SuperAdminRepository {
  Future<PlatformStats> getPlatformStats() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return PlatformStats(
      gmv: 35500,
      platformFees: 1775,
      sellerBalance: 33725,
      totalOrders: 7,
      totalProducts: 9,
      revenueTrend: [
        ChartDataPoint('Jan', 15000),
        ChartDataPoint('Feb', 22000),
        ChartDataPoint('Mar', 18000),
        ChartDataPoint('Apr', 25000),
        ChartDataPoint('May', 30000),
        ChartDataPoint('Jun', 45000),
      ],
      salesDistribution: {
        'Tech Haven': 15000,
        'Tools Master': 12000,
        'Accessory World': 8500,
      },
      sellerPerformance: [
        SellerPerformance('S1', 14000),
        SellerPerformance('S2', 10000),
        SellerPerformance('S3', 8000),
        SellerPerformance('S4', 12000),
      ],
    );
  }

  Future<List<SellerModel>> getSellers() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      SellerModel(
        id: '1',
        name: 'Tech Haven',
        email: 'seller-a@marketplace.com',
        productsCount: 3,
        totalSales: 15000,
        commissionRate: 5,
      ),
      SellerModel(
        id: '2',
        name: 'Accessory World',
        email: 'seller-b@marketplace.com',
        productsCount: 3,
        totalSales: 8500,
        commissionRate: 5,
      ),
      SellerModel(
        id: '3',
        name: 'Tools Master',
        email: 'seller-c@marketplace.com',
        productsCount: 3,
        totalSales: 12000,
        commissionRate: 5,
      ),
    ];
  }

  Future<List<SuperAdminOrderModel>> getAllOrders() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      SuperAdminOrderModel(
        id: 'order-joint-1',
        date: '1/23/2026',
        status: 'preparing',
        isJoint: true,
        amount: 1696.00,
        platformFee: 84.80,
        sellers: ['Tech Haven', 'Accessory World', 'Tools Master'],
        sellerStatus: {
          'Tech Haven': 'Completed',
          'Accessory World': 'Waiting',
          'Tools Master': 'Waiting',
        },
      ),
      SuperAdminOrderModel(
        id: 'order-2',
        date: '1/20/2026',
        status: 'delivered',
        isJoint: false,
        amount: 899.00,
        platformFee: 44.95,
        sellers: ['Tech Haven'],
      ),
      SuperAdminOrderModel(
        id: 'order-3',
        date: '1/24/2026',
        status: 'confirmed',
        isJoint: false,
        amount: 208.00,
        platformFee: 10.40,
        sellers: ['Accessory World'],
      ),
      SuperAdminOrderModel(
        id: 'ORD-1774516960395-BNU4LEPPW',
        date: '3/26/2026',
        status: 'new',
        isJoint: false,
        amount: 103.95,
        platformFee: 4.95,
        sellers: ['Accessory World'],
      ),
    ];
  }

  Future<FinanceData> getFinanceData() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return FinanceData(
      totalRevenue: 1775,
      sellerPayoutsDue: 33725,
      activeSellers: 3,
      sellerFinancials: [
        SellerFinancial(
          name: 'Tech Haven',
          email: 'seller-a@marketplace.com',
          totalSales: 15000,
          platformFee: 750,
          netPayout: 14250,
          status: 'Pending',
        ),
        SellerFinancial(
          name: 'Accessory World',
          email: 'seller-b@marketplace.com',
          totalSales: 8500,
          platformFee: 425,
          netPayout: 8075,
          status: 'Pending',
        ),
        SellerFinancial(
          name: 'Tools Master',
          email: 'seller-c@marketplace.com',
          totalSales: 12000,
          platformFee: 600,
          netPayout: 11400,
          status: 'Pending',
        ),
      ],
      payoutHistory: [
        PayoutRecord(
          sellerName: 'Tech Haven',
          date: '1/15/2026',
          description: 'January payout',
          amount: 9500,
          ordersCount: 2,
        ),
      ],
    );
  }
}

class FinanceData {
  final double totalRevenue;
  final double sellerPayoutsDue;
  final int activeSellers;
  final List<SellerFinancial> sellerFinancials;
  final List<PayoutRecord> payoutHistory;

  FinanceData({
    required this.totalRevenue,
    required this.sellerPayoutsDue,
    required this.activeSellers,
    required this.sellerFinancials,
    required this.payoutHistory,
  });
}
