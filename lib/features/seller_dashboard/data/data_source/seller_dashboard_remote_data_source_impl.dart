import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/seller_dashboard/data/data_source/seller_dashboard_remote_data_source.dart';
import 'package:flutter_tdd/features/seller_dashboard/data/models/chart_point_model.dart';
import 'package:flutter_tdd/features/seller_dashboard/data/models/order_model.dart';
import 'package:flutter_tdd/features/seller_dashboard/data/models/product_model.dart';
import 'package:flutter_tdd/features/seller_dashboard/data/models/seller_dashboard_model.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/order_entity.dart';
import 'package:flutter_tdd/features/seller_dashboard/domain/entity/seller_dashboard_entity.dart';

@Injectable(as: SellerDashboardRemoteDataSource)
class SellerDashboardRemoteDataSourceImpl
    implements SellerDashboardRemoteDataSource {
  @override
  Future<MyResult<SellerDashboardEntity>> getDashboard(String period) async {
    await Future<void>.delayed(const Duration(milliseconds: 800));

    final now = DateTime.now();

    final pendingOrders = [
      OrderModel(
        id: '1',
        orderNumber: '#١٢٣٤',
        buyerName: 'د. أحمد محمد',
        buyerInitial: 'أ',
        itemsCount: 3,
        totalAmount: 450.0,
        status: OrderStatus.newOrder,
        createdAt: now,
      ),
      OrderModel(
        id: '2',
        orderNumber: '#١٢٣٥',
        buyerName: 'عيادة الأمل',
        buyerInitial: 'ع',
        itemsCount: 5,
        totalAmount: 890.0,
        status: OrderStatus.newOrder,
        createdAt: now.subtract(const Duration(hours: 1)),
      ),
      OrderModel(
        id: '3',
        orderNumber: '#١٢٣٦',
        buyerName: 'د. سارة علي',
        buyerInitial: 'س',
        itemsCount: 2,
        totalAmount: 320.0,
        status: OrderStatus.newOrder,
        createdAt: now.subtract(const Duration(hours: 2)),
      ),
    ];

    final lowStockProducts = [
      const ProductModel(
        id: 'p1',
        name: 'فرشاة أسنان طبية',
        currentStock: 3,
        minStock: 10,
      ),
      const ProductModel(
        id: 'p2',
        name: 'معجون تبييض',
        currentStock: 5,
        minStock: 15,
      ),
    ];

    final revenueChart = [
      const ChartPointModel(day: 'سبت', amount: 800),
      const ChartPointModel(day: 'أحد', amount: 1100),
      const ChartPointModel(day: 'اثن', amount: 950),
      const ChartPointModel(day: 'ثلا', amount: 1400),
      const ChartPointModel(day: 'أرب', amount: 750),
      const ChartPointModel(day: 'خمي', amount: 1250),
      const ChartPointModel(day: 'جمع', amount: 600),
    ];

    final recentOrders = [
      OrderModel(
        id: '4',
        orderNumber: '#١٢٣٧',
        buyerName: 'د. خالد العمري',
        buyerInitial: 'خ',
        itemsCount: 4,
        totalAmount: 620.0,
        status: OrderStatus.confirmed,
        createdAt: now.subtract(const Duration(hours: 3)),
      ),
      OrderModel(
        id: '5',
        orderNumber: '#١٢٣٨',
        buyerName: 'مركز طب الأسنان',
        buyerInitial: 'م',
        itemsCount: 8,
        totalAmount: 1400.0,
        status: OrderStatus.shipped,
        createdAt: now.subtract(const Duration(hours: 5)),
      ),
      OrderModel(
        id: '6',
        orderNumber: '#١٢٣٩',
        buyerName: 'د. نورا السالم',
        buyerInitial: 'ن',
        itemsCount: 2,
        totalAmount: 280.0,
        status: OrderStatus.delivered,
        createdAt: now.subtract(const Duration(hours: 8)),
      ),
      OrderModel(
        id: '7',
        orderNumber: '#١٢٤٠',
        buyerName: 'عيادة الشفاء',
        buyerInitial: 'ع',
        itemsCount: 6,
        totalAmount: 950.0,
        status: OrderStatus.processing,
        createdAt: now.subtract(const Duration(days: 1)),
      ),
      OrderModel(
        id: '8',
        orderNumber: '#١٢٤١',
        buyerName: 'د. محمد حسن',
        buyerInitial: 'م',
        itemsCount: 1,
        totalAmount: 150.0,
        status: OrderStatus.cancelled,
        createdAt: now.subtract(const Duration(days: 1, hours: 2)),
      ),
    ];

    final dashboard = SellerDashboardModel(
      storeName: 'متجر الأسنان',
      notificationCount: 3,
      todayRevenue: 1250.0,
      todayRevenueChange: 23.0,
      pendingOrdersCount: 3,
      totalProducts: 47,
      draftProducts: 3,
      storeRating: 4.8,
      ratingCount: 52,
      pendingOrders: pendingOrders,
      lowStockProducts: lowStockProducts,
      revenueChart: revenueChart,
      recentOrders: recentOrders,
      sellerStatus: 'approved',
    );

    return MyResult.isSuccess(dashboard);
  }

  @override
  Future<MyResult<OrderEntity>> confirmOrder(String orderId) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final confirmedOrder = OrderModel(
      id: orderId,
      orderNumber: '#----',
      buyerName: '',
      buyerInitial: '',
      itemsCount: 0,
      totalAmount: 0,
      status: OrderStatus.confirmed,
      createdAt: DateTime.now(),
    );
    return MyResult.isSuccess(confirmedOrder);
  }
}
