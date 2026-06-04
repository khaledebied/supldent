part of 'seller_low_stock_page_imports.dart';

@RoutePage()
class SellerLowStockPage extends StatefulWidget {
  const SellerLowStockPage({super.key});

  @override
  State<SellerLowStockPage> createState() => _SellerLowStockPageState();
}

class _SellerLowStockPageState extends State<SellerLowStockPage> {
  late final SellerLowStockPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SellerLowStockPageController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: const DefaultAppBar(title: 'منتجات على وشك النفاد'),
      body: Column(
        children: [
          SizedBox(height: 12.h),
          StockUrgencyFilterWidget(filterCubit: _controller.filterCubit),
          SizedBox(height: 12.h),
          Expanded(
            child: BlocBuilder<GenericBloc<StockUrgencyFilter>,
                GenericState<StockUrgencyFilter>>(
              bloc: _controller.filterCubit,
              builder: (context, state) {
                final products =
                    _controller.filteredProducts(state.data);

                if (products.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.inventory_2_outlined,
                          size: 64.r,
                          color: colors.disableGray,
                        ),
                        SizedBox(height: 12.h),
                        Text(
                          'لا توجد منتجات في هذه الفئة',
                          style: AppTextStyle.s16_w500(
                              color: colors.subTextGreyColor),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: EdgeInsets.only(bottom: 24.h),
                  itemCount: products.length,
                  itemBuilder: (context, index) =>
                      LowStockProductCardWidget(product: products[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
