import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_tdd/core/enums/product_status.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/features/seller_products/domain/entity/seller_product_entity.dart';
import 'package:flutter_tdd/features/seller_products/domain/use_cases/add_product_use_case.dart';
import 'package:flutter_tdd/features/seller_products/domain/use_cases/edit_product_use_case.dart';
import 'package:flutter_tdd/features/seller_products/domain/repositories/seller_products_repository.dart';

import 'add_edit_product_state.dart';

@injectable
class AddEditProductCubit extends Cubit<AddEditProductState> {
  final AddProductUseCase _addProduct;
  final EditProductUseCase _editProduct;
  final SellerProductsRepository _repository;

  AddEditProductCubit(this._addProduct, this._editProduct, this._repository)
      : super(const AddEditProductState());

  void prefillFromEntity(SellerProductEntity entity) {
    emit(AddEditProductState(
      title: entity.title,
      categoryId: entity.categoryId,
      brand: entity.brand,
      description: entity.description,
      priceText: entity.price.toString(),
      originalPriceText: entity.originalPrice?.toString() ?? '',
      stockQtyText: entity.stockQty.toString(),
      sku: entity.sku,
      lowStockThresholdText: entity.lowStockThreshold.toString(),
      weightText: entity.weight?.toString() ?? '',
      dimensions: entity.dimensions,
      uploadedImageUrls: List<String>.from(entity.images),
      status: entity.status,
    ));
  }

  void updateTitle(String value) =>
      emit(state.copyWith(title: value));

  void updateCategory(String id, String name) =>
      emit(state.copyWith(categoryId: id, categoryName: name));

  void updateBrand(String value) =>
      emit(state.copyWith(brand: value.isEmpty ? null : value));

  void updateDescription(String value) =>
      emit(state.copyWith(description: value.isEmpty ? null : value));

  void updatePrice(String value) =>
      emit(state.copyWith(priceText: value));

  void updateOriginalPrice(String value) =>
      emit(state.copyWith(originalPriceText: value));

  void updateStockQty(String value) =>
      emit(state.copyWith(stockQtyText: value));

  void updateSku(String value) =>
      emit(state.copyWith(sku: value.isEmpty ? null : value));

  void updateLowStockThreshold(String value) =>
      emit(state.copyWith(lowStockThresholdText: value));

  void updateWeight(String value) =>
      emit(state.copyWith(weightText: value));

  void updateDimensions(String value) =>
      emit(state.copyWith(dimensions: value.isEmpty ? null : value));

  void addPendingImage(File file) {
    final updated = [...state.pendingImageFiles, file];
    emit(state.copyWith(pendingImageFiles: updated));
  }

  void removePendingImage(int index) {
    final updated = List<File>.from(state.pendingImageFiles)..removeAt(index);
    emit(state.copyWith(pendingImageFiles: updated));
  }

  void removeUploadedImage(int index) {
    final updated = List<String>.from(state.uploadedImageUrls)..removeAt(index);
    emit(state.copyWith(uploadedImageUrls: updated));
  }

  void reorderImages(int oldIndex, int newIndex) {
    final updated = List<String>.from(state.uploadedImageUrls);
    final item = updated.removeAt(oldIndex);
    updated.insert(newIndex, item);
    emit(state.copyWith(uploadedImageUrls: updated));
  }

  Future<SellerProductEntity?> publishProduct({String? editId}) async {
    if (!state.canPublish) {
      AppSnackBar.showWarningSnackBar(message: 'يرجى ملء جميع الحقول المطلوبة وإضافة صورة واحدة على الأقل');
      return null;
    }
    return _submitProduct(status: ProductStatus.published, editId: editId);
  }

  Future<SellerProductEntity?> saveDraft({String? editId}) async {
    if (state.title.isEmpty) {
      AppSnackBar.showWarningSnackBar(message: 'يرجى إدخال اسم المنتج');
      return null;
    }
    return _submitProduct(status: ProductStatus.draft, editId: editId);
  }

  Future<SellerProductEntity?> _submitProduct({
    required ProductStatus status,
    String? editId,
  }) async {
    final uploadedUrls = List<String>.from(state.uploadedImageUrls);
    for (final file in state.pendingImageFiles) {
      final result = await _repository.uploadProductImage(file);
      result.when(
        isSuccess: (url) {
          if (url != null) uploadedUrls.add(url);
        },
        isError: (_) {},
      );
    }

    final product = SellerProductEntity(
      id: editId ?? '',
      sellerId: 's1',
      title: state.title,
      description: state.description,
      categoryId: state.categoryId ?? '',
      brand: state.brand,
      sku: state.sku,
      price: double.tryParse(state.priceText) ?? 0,
      originalPrice: state.originalPriceText.isNotEmpty
          ? double.tryParse(state.originalPriceText)
          : null,
      stockQty: int.tryParse(state.stockQtyText) ?? 0,
      lowStockThreshold: int.tryParse(state.lowStockThresholdText) ?? 10,
      images: uploadedUrls,
      status: status,
      weight: state.weightText.isNotEmpty
          ? double.tryParse(state.weightText)
          : null,
      dimensions: state.dimensions,
      createdAt: DateTime.now(),
    );

    final result = editId != null
        ? await _editProduct(product)
        : await _addProduct(product);

    return result.when(
      isSuccess: (entity) {
        final successMsg = status == ProductStatus.published
            ? 'تم نشر المنتج بنجاح'
            : 'تم حفظ المسودة بنجاح';
        AppSnackBar.showSuccessSnackBar(successMsg);
        return entity;
      },
      isError: (error) {
        AppSnackBar.showErrorSnackBar(error: error);
        return null;
      },
    );
  }
}
