import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/buyer_home/data/data_source/home_remote_data_source.dart';
import 'package:flutter_tdd/features/buyer_home/domain/entity/banner_entity.dart';
import 'package:flutter_tdd/features/buyer_home/domain/entity/category_entity.dart';
import 'package:flutter_tdd/features/buyer_home/domain/entity/home_entity.dart';
import 'package:flutter_tdd/features/buyer_home/domain/entity/product_entity.dart';

@Injectable(as: HomeRemoteDataSource)
class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  static final _mockBanners = [
    BannerEntity(
      id: 'b1',
      title: 'عروض الأسنان الاحترافية',
      subtitle: 'خصومات تصل إلى ٤٠٪ على أدوات طب الأسنان',
      ctaLabel: 'تسوق الآن',
      deepLink: 'category/tools',
      bgColorStart: const Color(0xFF1E88E5),
      bgColorEnd: const Color(0xFF1565C0),
    ),
    BannerEntity(
      id: 'b2',
      title: 'منتجات العناية بالأسنان',
      subtitle: 'أفضل الماركات العالمية بأسعار تنافسية',
      ctaLabel: 'اكتشف المزيد',
      deepLink: 'category/care',
      bgColorStart: const Color(0xFF26C6DA),
      bgColorEnd: const Color(0xFF00838F),
    ),
    BannerEntity(
      id: 'b3',
      title: 'أجهزة الأشعة المتطورة',
      subtitle: 'أحدث تقنيات التصوير الطبي الرقمي',
      ctaLabel: 'تعرف أكثر',
      deepLink: 'category/radiology',
      bgColorStart: const Color(0xFF7B1FA2),
      bgColorEnd: const Color(0xFF4A148C),
    ),
  ];

  static final _mockCategories = [
    CategoryEntity(
      id: 'cat1',
      name: 'أدوات الفحص',
      icon: Icons.medical_services_rounded,
      color: const Color(0xFF1E88E5),
      productCount: 128,
    ),
    CategoryEntity(
      id: 'cat2',
      name: 'التعقيم',
      icon: Icons.sanitizer_rounded,
      color: const Color(0xFF43A047),
      productCount: 85,
    ),
    CategoryEntity(
      id: 'cat3',
      name: 'مواد الحشو',
      icon: Icons.science_rounded,
      color: const Color(0xFFE67E22),
      productCount: 213,
    ),
    CategoryEntity(
      id: 'cat4',
      name: 'التخدير',
      icon: Icons.medication_rounded,
      color: const Color(0xFFE53935),
      productCount: 56,
    ),
    CategoryEntity(
      id: 'cat5',
      name: 'الأشعة',
      icon: Icons.radio_outlined,
      color: const Color(0xFF7B1FA2),
      productCount: 34,
    ),
    CategoryEntity(
      id: 'cat6',
      name: 'الطرطير',
      icon: Icons.cleaning_services_rounded,
      color: const Color(0xFF26C6DA),
      productCount: 97,
    ),
  ];

  static final _mockDeals = [
    ProductEntity(
      id: 'deal1',
      title: 'فرشاة أسنان كهربائية Oral-B Pro',
      price: 270.0,
      originalPrice: 450.0,
      sellerName: 'مستلزمات دنتال',
      rating: 4.7,
      ratingCount: 312,
      isFavorite: false,
      stockQty: 25,
      categoryId: 'cat1',
    ),
    ProductEntity(
      id: 'deal2',
      title: 'معجون Colgate طبي للتبييض',
      price: 65.0,
      originalPrice: 95.0,
      sellerName: 'نور للتوريدات',
      rating: 4.5,
      ratingCount: 189,
      isFavorite: true,
      stockQty: 50,
      categoryId: 'cat2',
    ),
    ProductEntity(
      id: 'deal3',
      title: 'مجموعة أدوات الكشف الاحترافية',
      price: 185.0,
      originalPrice: 280.0,
      sellerName: 'الأهرام ميديكال',
      rating: 4.8,
      ratingCount: 74,
      isFavorite: false,
      stockQty: 12,
      categoryId: 'cat1',
    ),
    ProductEntity(
      id: 'deal4',
      title: 'خيط أسنان طبي مشمع ٥٠م',
      price: 35.0,
      originalPrice: 55.0,
      sellerName: 'مستلزمات دنتال',
      rating: 4.3,
      ratingCount: 445,
      isFavorite: false,
      stockQty: 100,
      categoryId: 'cat2',
    ),
  ];

  static final _mockLatest = [
    ProductEntity(
      id: 'p1',
      title: 'إبرة تخدير موضعية ٢٧G',
      price: 45.0,
      sellerName: 'ميديكل لاين',
      rating: 4.6,
      ratingCount: 88,
      isFavorite: false,
      stockQty: 200,
      categoryId: 'cat4',
    ),
    ProductEntity(
      id: 'p2',
      title: 'راتنج مركب نانو Filtek',
      price: 320.0,
      originalPrice: 380.0,
      sellerName: 'الأهرام ميديكال',
      rating: 4.9,
      ratingCount: 56,
      isFavorite: true,
      stockQty: 30,
      categoryId: 'cat3',
    ),
    ProductEntity(
      id: 'p3',
      title: 'قفازات لاتكس طبية — ١٠٠ قطعة',
      price: 120.0,
      sellerName: 'نور للتوريدات',
      rating: 4.4,
      ratingCount: 234,
      isFavorite: false,
      stockQty: 75,
      categoryId: 'cat2',
    ),
    ProductEntity(
      id: 'p4',
      title: 'مرآة فحص أسنان مضيئة LED',
      price: 95.0,
      originalPrice: 130.0,
      sellerName: 'مستلزمات دنتال',
      rating: 4.7,
      ratingCount: 142,
      isFavorite: false,
      stockQty: 45,
      categoryId: 'cat1',
    ),
    ProductEntity(
      id: 'p5',
      title: 'محلول تعقيم Cidex OPA',
      price: 210.0,
      sellerName: 'ميديكل لاين',
      rating: 4.8,
      ratingCount: 67,
      isFavorite: false,
      stockQty: 20,
      categoryId: 'cat2',
    ),
    ProductEntity(
      id: 'p6',
      title: 'سماعة طبية طب أسنان ديجيتال',
      price: 750.0,
      originalPrice: 900.0,
      sellerName: 'الأهرام ميديكال',
      rating: 4.5,
      ratingCount: 29,
      isFavorite: true,
      stockQty: 8,
      categoryId: 'cat1',
    ),
  ];

  @override
  Future<MyResult<HomeEntity>> getHome() async {
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    return MyResult.isSuccess(
      HomeEntity(
        banners: _mockBanners,
        categories: _mockCategories,
        dealsProducts: _mockDeals,
        latestProducts: _mockLatest,
        dealsEndTime: DateTime.now().add(const Duration(hours: 5, minutes: 30)),
      ),
    );
  }

  @override
  Future<MyResult<bool>> addToCart(String productId, int qty) async {
    await Future<void>.delayed(const Duration(milliseconds: 800));
    return const MyResult.isSuccess(true);
  }

  @override
  Future<MyResult<bool>> toggleFavorite(String productId) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return const MyResult.isSuccess(true);
  }
}
