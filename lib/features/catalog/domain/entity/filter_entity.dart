class FilterEntity {
  final double priceMin;
  final double priceMax;
  final int? minRating;
  final List<String> brands;
  final bool inStockOnly;
  final bool verifiedSellersOnly;

  const FilterEntity({
    this.priceMin = 0,
    this.priceMax = 10000,
    this.minRating,
    this.brands = const [],
    this.inStockOnly = false,
    this.verifiedSellersOnly = false,
  });

  static const FilterEntity empty = FilterEntity();

  int get activeCount {
    int count = 0;
    if (priceMin > 0 || priceMax < 10000) count++;
    if (minRating != null) count++;
    if (brands.isNotEmpty) count++;
    if (inStockOnly) count++;
    if (verifiedSellersOnly) count++;
    return count;
  }

  bool get hasFilters => activeCount > 0;

  FilterEntity copyWith({
    double? priceMin,
    double? priceMax,
    int? Function()? minRating,
    List<String>? brands,
    bool? inStockOnly,
    bool? verifiedSellersOnly,
  }) =>
      FilterEntity(
        priceMin: priceMin ?? this.priceMin,
        priceMax: priceMax ?? this.priceMax,
        minRating: minRating != null ? minRating() : this.minRating,
        brands: brands ?? this.brands,
        inStockOnly: inStockOnly ?? this.inStockOnly,
        verifiedSellersOnly: verifiedSellersOnly ?? this.verifiedSellersOnly,
      );

  Map<String, dynamic> toQueryMap() => {
        if (priceMin > 0) 'price_min': priceMin.toInt(),
        if (priceMax < 10000) 'price_max': priceMax.toInt(),
        if (minRating != null) 'min_rating': minRating,
        if (brands.isNotEmpty) 'brands': brands.join(','),
        if (inStockOnly) 'in_stock': true,
        if (verifiedSellersOnly) 'verified': true,
      };
}
