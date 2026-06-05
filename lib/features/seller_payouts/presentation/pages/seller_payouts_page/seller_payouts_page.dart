part of 'seller_payouts_page_imports.dart';

@RoutePage()
class SellerPayoutsPage extends StatefulWidget {
  const SellerPayoutsPage({super.key});

  @override
  State<SellerPayoutsPage> createState() => _SellerPayoutsPageState();
}

class _SellerPayoutsPageState extends State<SellerPayoutsPage> {
  late final SellerPayoutsPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SellerPayoutsPageController()..init();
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
      body: Column(
        children: [
          _buildHeader(context, colors),
          Expanded(
            child: BlocBuilder<PayoutsBloc, BaseState<SellerPayoutsEntity>>(
              bloc: _controller.payoutsBloc,
              builder: (context, state) {
                if (state.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state.isFailure) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.error_outline,
                            size: 48.r, color: colors.dangerColor),
                        SizedBox(height: 12.h),
                        TextButton(
                          onPressed: _controller.payoutsBloc.loadPayouts,
                          child: Text(
                            'إعادة المحاولة',
                            style: AppTextStyle.s14_w500(
                                color: colors.sellerOrange),
                          ),
                        ),
                      ],
                    ),
                  );
                }
                final entity = state.data;
                return RefreshIndicator(
                  onRefresh: () async {
                    _controller.payoutsBloc.loadPayouts();
                    _controller.transactionBloc.loadTransactions(refresh: true);
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (entity != null) ...[
                          BalanceCardsRowWidget(entity: entity),
                          _buildWithdrawalCard(colors, entity),
                        ],
                        _buildTransactionSection(colors),
                        SizedBox(height: 24.h),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppColors colors) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12.h,
        bottom: 16.h,
        left: 16.w,
        right: 16.w,
      ),
      decoration: BoxDecoration(
        color: colors.sellerOrange,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(16.r),
          bottomRight: Radius.circular(16.r),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => context.router.maybePop(),
            icon: Icon(Icons.arrow_back, color: colors.white),
          ),
          Expanded(
            child: Text(
              'المدفوعات',
              style: AppTextStyle.s20_w700(color: colors.white),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(width: 48.w),
        ],
      ),
    );
  }

  Widget _buildWithdrawalCard(
      AppColors colors, SellerPayoutsEntity entity) {
    final hasBankAccount = entity.bankAccount != null;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'طلب سحب',
            style: AppTextStyle.s16_w700(color: colors.textColor),
          ),
          SizedBox(height: 12.h),
          if (!hasBankAccount)
            _buildNoBankAccountPrompt(colors)
          else ...[
            _buildBankAccountInfo(colors, entity),
            SizedBox(height: 12.h),
            _buildAmountInput(colors, entity),
            SizedBox(height: 16.h),
            BlocBuilder<PayoutsBloc, BaseState<SellerPayoutsEntity>>(
              bloc: _controller.payoutsBloc,
              builder: (context, state) {
                return BlocBuilder<GenericBloc<String>, GenericState<String>>(
                  bloc: _controller.withdrawAmountCubit,
                  builder: (context, _) {
                    return AsyncButton(
                      text: 'سحب الأموال',
                      bgColor: colors.tealColor,
                      txtColor: colors.white,
                      enabled: _controller.canWithdraw,
                      onPressed: _controller.onRequestWithdrawal,
                    );
                  },
                );
              },
            ),
            SizedBox(height: 8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.info_outline,
                    size: 14.r, color: colors.subTextGreyColor),
                SizedBox(width: 4.w),
                Text(
                  'يتم التحويل خلال ٣ أيام عمل',
                  style:
                      AppTextStyle.s11_w400(color: colors.subTextGreyColor),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildNoBankAccountPrompt(AppColors colors) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: colors.sellerAmberGradientStart.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
            color: colors.sellerAmberGradientStart.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.account_balance_outlined,
              color: colors.sellerAmberGradientStart, size: 20.r),
          SizedBox(width: 8.w),
          Text(
            'أضف حساب بنكي أولاً لتتمكن من السحب',
            style: AppTextStyle.s12_w500(
                color: colors.sellerAmberGradientStart),
          ),
        ],
      ),
    );
  }

  Widget _buildBankAccountInfo(
      AppColors colors, SellerPayoutsEntity entity) {
    final bank = entity.bankAccount!;
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        children: [
          Icon(Icons.account_balance_outlined,
              color: colors.tealColor, size: 20.r),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  bank.bankName,
                  style: AppTextStyle.s14_w700(color: colors.textColor),
                ),
                Text(
                  bank.maskedAccountNumber,
                  style:
                      AppTextStyle.s11_w400(color: colors.subTextGreyColor),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {},
            child: Text(
              'تعديل',
              style: AppTextStyle.s12_w500(color: colors.tealColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAmountInput(
      AppColors colors, SellerPayoutsEntity entity) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'مبلغ السحب (ج.م)',
          style: AppTextStyle.s12_w500(color: colors.subTextGreyColor),
        ),
        SizedBox(height: 6.h),
        TextField(
          controller: _controller.amountController,
          keyboardType:
              const TextInputType.numberWithOptions(decimal: false),
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onChanged: (v) {
            _controller.withdrawAmountCubit.onUpdateData(v);
            setState(() {});
          },
          decoration: InputDecoration(
            hintText: 'أدخل المبلغ (الحد الأدنى ٥٠٠ ج.م)',
            hintStyle:
                AppTextStyle.s12_w400(color: colors.subTextGreyColor),
            contentPadding:
                EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: colors.disableGray),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide:
                  BorderSide(color: colors.disableGray.withValues(alpha: 0.5)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: colors.tealColor),
            ),
            suffixText: 'ج.م',
            suffixStyle:
                AppTextStyle.s14_w700(color: colors.subTextGreyColor),
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          'الرصيد المتاح: ${entity.availableBalance.toStringAsFixed(0)} ج.م',
          style: AppTextStyle.s11_w400(color: colors.subTextGreyColor),
        ),
      ],
    );
  }

  Widget _buildTransactionSection(AppColors colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 12.h),
          child: Text(
            'سجل المعاملات',
            style: AppTextStyle.s16_w700(color: colors.textColor),
          ),
        ),
        BlocBuilder<GenericBloc<TransactionType>,
            GenericState<TransactionType>>(
          bloc: _controller.transactionFilterCubit,
          builder: (context, filterState) {
            return AppFilterChipList<TransactionType>(
              items: const [
                (TransactionType.all, 'الكل'),
                (TransactionType.orderPayment, 'مدفوعات طلبات'),
                (TransactionType.withdrawal, 'مسحوبات'),
              ],
              selected: filterState.data,
              onSelected: _controller.onFilterChanged,
              activeColor: colors.tealColor,
            );
          },
        ),
        SizedBox(height: 12.h),
        BlocBuilder<TransactionListBloc, BaseState<List<TransactionEntity>>>(
          bloc: _controller.transactionBloc,
          builder: (context, state) {
            if (state.isLoading) {
              return Padding(
                padding: EdgeInsets.all(24.r),
                child: const Center(child: CircularProgressIndicator()),
              );
            }
            final transactions = state.data ?? [];
            if (transactions.isEmpty) {
              return Padding(
                padding: EdgeInsets.all(32.r),
                child: Center(
                  child: Column(
                    children: [
                      Icon(Icons.receipt_long_outlined,
                          size: 48.r, color: colors.disableGray),
                      SizedBox(height: 12.h),
                      Text(
                        'لا توجد معاملات',
                        style: AppTextStyle.s14_w500(
                            color: colors.subTextGreyColor),
                      ),
                    ],
                  ),
                ),
              );
            }
            return Column(
              children: transactions
                  .map((t) => TransactionItemWidget(transaction: t))
                  .toList(),
            );
          },
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: colors.tealColor),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              padding:
                  EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
            ),
            onPressed: () {},
            icon: Icon(Icons.picture_as_pdf_outlined,
                color: colors.tealColor, size: 18.r),
            label: Text(
              'تحميل كشف حساب PDF',
              style: AppTextStyle.s13_w500(color: colors.tealColor),
            ),
          ),
        ),
      ],
    );
  }
}
