import 'dart:io';

import 'package:flutter_tdd/core/enums/product_status.dart';

class AddEditProductState {
  final String title;
  final String? categoryId;
  final String? categoryName;
  final String? brand;
  final String? description;
  final String priceText;
  final String originalPriceText;
  final String stockQtyText;
  final String? sku;
  final String lowStockThresholdText;
  final String weightText;
  final String? dimensions;
  final List<String> uploadedImageUrls;
  final List<File> pendingImageFiles;
  final ProductStatus status;

  const AddEditProductState({
    this.title = '',
    this.categoryId,
    this.categoryName,
    this.brand,
    this.description,
    this.priceText = '',
    this.originalPriceText = '',
    this.stockQtyText = '',
    this.sku,
    this.lowStockThresholdText = '10',
    this.weightText = '',
    this.dimensions,
    this.uploadedImageUrls = const [],
    this.pendingImageFiles = const [],
    this.status = ProductStatus.draft,
  });

  bool get canPublish {
    return title.isNotEmpty &&
        categoryId != null &&
        priceText.isNotEmpty &&
        double.tryParse(priceText) != null &&
        (double.tryParse(priceText) ?? 0) > 0 &&
        stockQtyText.isNotEmpty &&
        int.tryParse(stockQtyText) != null &&
        (uploadedImageUrls.isNotEmpty || pendingImageFiles.isNotEmpty);
  }

  List<String> get allImages => [...uploadedImageUrls];

  AddEditProductState copyWith({
    String? title,
    String? categoryId,
    String? categoryName,
    String? brand,
    String? description,
    String? priceText,
    String? originalPriceText,
    String? stockQtyText,
    String? sku,
    String? lowStockThresholdText,
    String? weightText,
    String? dimensions,
    List<String>? uploadedImageUrls,
    List<File>? pendingImageFiles,
    ProductStatus? status,
  }) {
    return AddEditProductState(
      title: title ?? this.title,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      brand: brand ?? this.brand,
      description: description ?? this.description,
      priceText: priceText ?? this.priceText,
      originalPriceText: originalPriceText ?? this.originalPriceText,
      stockQtyText: stockQtyText ?? this.stockQtyText,
      sku: sku ?? this.sku,
      lowStockThresholdText: lowStockThresholdText ?? this.lowStockThresholdText,
      weightText: weightText ?? this.weightText,
      dimensions: dimensions ?? this.dimensions,
      uploadedImageUrls: uploadedImageUrls ?? this.uploadedImageUrls,
      pendingImageFiles: pendingImageFiles ?? this.pendingImageFiles,
      status: status ?? this.status,
    );
  }
}
