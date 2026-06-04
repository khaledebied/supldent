import 'chart_point_entity.dart';
import 'order_entity.dart';
import 'product_entity.dart';

class SellerDashboardEntity {
  final String storeName;
  final int notificationCount;
  final double todayRevenue;
  final double todayRevenueChange;
  final int pendingOrdersCount;
  final int totalProducts;
  final int draftProducts;
  final double storeRating;
  final int ratingCount;
  final List<OrderEntity> pendingOrders;
  final List<ProductEntity> lowStockProducts;
  final List<ChartPointEntity> revenueChart;
  final List<OrderEntity> recentOrders;
  final String sellerStatus;

  const SellerDashboardEntity({
    required this.storeName,
    required this.notificationCount,
    required this.todayRevenue,
    required this.todayRevenueChange,
    required this.pendingOrdersCount,
    required this.totalProducts,
    required this.draftProducts,
    required this.storeRating,
    required this.ratingCount,
    required this.pendingOrders,
    required this.lowStockProducts,
    required this.revenueChart,
    required this.recentOrders,
    required this.sellerStatus,
  });

  SellerDashboardEntity copyWith({
    String? storeName,
    int? notificationCount,
    double? todayRevenue,
    double? todayRevenueChange,
    int? pendingOrdersCount,
    int? totalProducts,
    int? draftProducts,
    double? storeRating,
    int? ratingCount,
    List<OrderEntity>? pendingOrders,
    List<ProductEntity>? lowStockProducts,
    List<ChartPointEntity>? revenueChart,
    List<OrderEntity>? recentOrders,
    String? sellerStatus,
  }) {
    return SellerDashboardEntity(
      storeName: storeName ?? this.storeName,
      notificationCount: notificationCount ?? this.notificationCount,
      todayRevenue: todayRevenue ?? this.todayRevenue,
      todayRevenueChange: todayRevenueChange ?? this.todayRevenueChange,
      pendingOrdersCount: pendingOrdersCount ?? this.pendingOrdersCount,
      totalProducts: totalProducts ?? this.totalProducts,
      draftProducts: draftProducts ?? this.draftProducts,
      storeRating: storeRating ?? this.storeRating,
      ratingCount: ratingCount ?? this.ratingCount,
      pendingOrders: pendingOrders ?? this.pendingOrders,
      lowStockProducts: lowStockProducts ?? this.lowStockProducts,
      revenueChart: revenueChart ?? this.revenueChart,
      recentOrders: recentOrders ?? this.recentOrders,
      sellerStatus: sellerStatus ?? this.sellerStatus,
    );
  }
}
