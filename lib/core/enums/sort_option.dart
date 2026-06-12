enum SortOption {
  relevant,
  priceLow,
  priceHigh,
  newest,
  rating;

  String get label => switch (this) {
        SortOption.relevant => 'الأكثر صلة',
        SortOption.priceLow => 'السعر: من الأقل للأعلى',
        SortOption.priceHigh => 'السعر: من الأعلى للأقل',
        SortOption.newest => 'الأحدث',
        SortOption.rating => 'الأعلى تقييماً',
      };

  String get apiValue => switch (this) {
        SortOption.relevant => 'relevant',
        SortOption.priceLow => 'price_asc',
        SortOption.priceHigh => 'price_desc',
        SortOption.newest => 'newest',
        SortOption.rating => 'rating',
      };
}
