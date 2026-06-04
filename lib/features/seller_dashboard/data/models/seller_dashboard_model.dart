import 'package:flutter_tdd/features/seller_dashboard/data/models/chart_point_model.dart';
import 'package:flutter_tdd/features/seller_dashboard/data/models/order_model.dart';
import 'package:flutter_tdd/features/seller_dashboard/data/models/product_model.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/seller_dashboard_entity.dart';

class SellerDashboardModel extends SellerDashboardEntity {
  const SellerDashboardModel({
    required super.storeName,
    required super.notificationCount,
    required super.todayRevenue,
    required super.todayRevenueChange,
    required super.pendingOrdersCount,
    required super.totalProducts,
    required super.draftProducts,
    required super.storeRating,
    required super.ratingCount,
    required super.pendingOrders,
    required super.lowStockProducts,
    required super.revenueChart,
    required super.recentOrders,
    required super.sellerStatus,
  });

  factory SellerDashboardModel.fromJson(Map<String, dynamic> json) {
    final pendingOrdersJson =
        (json['pending_orders'] as List<dynamic>?) ?? <dynamic>[];
    final lowStockJson =
        (json['low_stock_products'] as List<dynamic>?) ?? <dynamic>[];
    final chartJson =
        (json['revenue_chart'] as List<dynamic>?) ?? <dynamic>[];
    final recentJson =
        (json['recent_orders'] as List<dynamic>?) ?? <dynamic>[];

    return SellerDashboardModel(
      storeName: json['store_name'] as String? ?? '',
      notificationCount: json['notification_count'] as int? ?? 0,
      todayRevenue: (json['today_revenue'] as num?)?.toDouble() ?? 0.0,
      todayRevenueChange:
          (json['today_revenue_change'] as num?)?.toDouble() ?? 0.0,
      pendingOrdersCount: json['pending_orders_count'] as int? ?? 0,
      totalProducts: json['total_products'] as int? ?? 0,
      draftProducts: json['draft_products'] as int? ?? 0,
      storeRating: (json['store_rating'] as num?)?.toDouble() ?? 0.0,
      ratingCount: json['rating_count'] as int? ?? 0,
      pendingOrders: pendingOrdersJson
          .map((e) => OrderModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      lowStockProducts: lowStockJson
          .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      revenueChart: chartJson
          .map((e) => ChartPointModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      recentOrders: recentJson
          .map((e) => OrderModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      sellerStatus: json['seller_status'] as String? ?? 'pending',
    );
  }
}
