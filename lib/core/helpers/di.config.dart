// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter_tdd/core/helpers/file_service.dart' as _i323;
import 'package:flutter_tdd/core/helpers/global_context.dart' as _i769;
import 'package:flutter_tdd/core/helpers/global_notification.dart' as _i443;
import 'package:flutter_tdd/core/helpers/loading_helper.dart' as _i934;
import 'package:flutter_tdd/core/helpers/psermission_services.dart' as _i577;
import 'package:flutter_tdd/core/helpers/share_services.dart' as _i940;
import 'package:flutter_tdd/core/helpers/utilities.dart' as _i652;
import 'package:flutter_tdd/core/http/dio_helper/actions/delete.dart' as _i146;
import 'package:flutter_tdd/core/http/dio_helper/actions/get.dart' as _i687;
import 'package:flutter_tdd/core/http/dio_helper/actions/patch.dart' as _i1065;
import 'package:flutter_tdd/core/http/dio_helper/actions/post.dart' as _i20;
import 'package:flutter_tdd/core/http/dio_helper/actions/put.dart' as _i106;
import 'package:flutter_tdd/core/http/dio_helper/utils/dio_header.dart'
    as _i627;
import 'package:flutter_tdd/core/http/dio_helper/utils/dio_options.dart'
    as _i466;
import 'package:flutter_tdd/core/http/dio_helper/utils/handle_errors.dart'
    as _i974;
import 'package:flutter_tdd/core/http/dio_helper/utils/handle_json_response.dart'
    as _i893;
import 'package:flutter_tdd/core/http/dio_helper/utils/handle_request_body.dart'
    as _i45;
import 'package:flutter_tdd/core/http/generic_http/generic_http.dart' as _i798;
import 'package:flutter_tdd/core/network/network_info.dart' as _i407;
import 'package:flutter_tdd/features/auth/presentation/manager/complete_profile_cubit/complete_profile_cubit.dart'
    as _i198;
import 'package:flutter_tdd/features/auth/presentation/manager/login_cubit/login_cubit.dart'
    as _i39;
import 'package:flutter_tdd/features/onboarding/data/data_source/onboarding_local_data_source.dart'
    as _i670;
import 'package:flutter_tdd/features/onboarding/domain/use_cases/is_onboarding_complete_use_case.dart'
    as _i736;
import 'package:flutter_tdd/features/onboarding/domain/use_cases/save_onboarding_complete_use_case.dart'
    as _i292;
import 'package:flutter_tdd/features/onboarding/presentation/manager/onboarding_cubit/onboarding_cubit.dart'
    as _i251;
import 'package:flutter_tdd/features/onboarding/presentation/manager/role_selection_cubit/role_selection_cubit.dart'
    as _i1041;
import 'package:flutter_tdd/features/seller_dashboard/data/data_source/seller_dashboard_remote_data_source.dart'
    as _i958;
import 'package:flutter_tdd/features/seller_dashboard/data/data_source/seller_dashboard_remote_data_source_impl.dart'
    as _i719;
import 'package:flutter_tdd/features/seller_dashboard/data/repositories/seller_dashboard_repository_impl.dart'
    as _i73;
import 'package:flutter_tdd/features/seller_dashboard/domain/repositories/seller_dashboard_repository.dart'
    as _i468;
import 'package:flutter_tdd/features/seller_dashboard/domain/use_cases/confirm_order_use_case.dart'
    as _i16;
import 'package:flutter_tdd/features/seller_dashboard/domain/use_cases/get_dashboard_use_case.dart'
    as _i493;
import 'package:flutter_tdd/features/seller_dashboard/domain/use_cases/get_order_details_use_case.dart'
    as _i227;
import 'package:flutter_tdd/features/seller_dashboard/domain/use_cases/update_order_status_use_case.dart'
    as _i218;
import 'package:flutter_tdd/features/seller_dashboard/presentation/manager/chart_period_cubit/chart_period_cubit.dart'
    as _i513;
import 'package:flutter_tdd/features/seller_dashboard/presentation/manager/dashboard_bloc/seller_dashboard_bloc.dart'
    as _i1038;
import 'package:flutter_tdd/features/seller_products/data/data_source/seller_products_remote_data_source.dart'
    as _i116;
import 'package:flutter_tdd/features/seller_products/data/data_source/seller_products_remote_data_source_impl.dart'
    as _i21;
import 'package:flutter_tdd/features/seller_products/data/repositories/seller_products_repository_impl.dart'
    as _i479;
import 'package:flutter_tdd/features/seller_products/domain/repositories/seller_products_repository.dart'
    as _i743;
import 'package:flutter_tdd/features/seller_products/domain/use_cases/add_product_use_case.dart'
    as _i811;
import 'package:flutter_tdd/features/seller_products/domain/use_cases/bulk_import_use_case.dart'
    as _i154;
import 'package:flutter_tdd/features/seller_products/domain/use_cases/delete_product_use_case.dart'
    as _i500;
import 'package:flutter_tdd/features/seller_products/domain/use_cases/edit_product_use_case.dart'
    as _i653;
import 'package:flutter_tdd/features/seller_products/domain/use_cases/get_categories_use_case.dart'
    as _i605;
import 'package:flutter_tdd/features/seller_products/domain/use_cases/get_seller_products_use_case.dart'
    as _i31;
import 'package:flutter_tdd/features/seller_products/presentation/manager/add_edit_product_cubit/add_edit_product_cubit.dart'
    as _i136;
import 'package:flutter_tdd/features/seller_products/presentation/manager/product_list_bloc/product_list_bloc.dart'
    as _i472;
import 'package:flutter_tdd/features/splash/data/data_source/splash_remote_data_source.dart'
    as _i101;
import 'package:flutter_tdd/features/splash/domain/use_cases/validate_session_use_case.dart'
    as _i883;
import 'package:flutter_tdd/features/splash/presentation/manager/splash_cubit/splash_cubit.dart'
    as _i911;
import 'package:flutter_tdd/features/seller_inventory/data/data_source/seller_inventory_remote_data_source.dart'
    as _i_inv_ds;
import 'package:flutter_tdd/features/seller_inventory/data/data_source/seller_inventory_remote_data_source_impl.dart'
    as _i_inv_ds_impl;
import 'package:flutter_tdd/features/seller_inventory/data/repositories/seller_inventory_repository_impl.dart'
    as _i_inv_repo_impl;
import 'package:flutter_tdd/features/seller_inventory/domain/repositories/seller_inventory_repository.dart'
    as _i_inv_repo;
import 'package:flutter_tdd/features/seller_inventory/domain/use_cases/get_inventory_use_case.dart'
    as _i_inv_get;
import 'package:flutter_tdd/features/seller_inventory/domain/use_cases/update_stock_use_case.dart'
    as _i_inv_update;
import 'package:flutter_tdd/features/seller_inventory/domain/use_cases/bulk_update_stock_use_case.dart'
    as _i_inv_bulk;
import 'package:flutter_tdd/features/seller_inventory/presentation/manager/inventory_bloc/inventory_bloc.dart'
    as _i_inv_bloc;
import 'package:flutter_tdd/features/buyer_home/data/data_source/home_remote_data_source.dart'
    as _i_home_ds;
import 'package:flutter_tdd/features/buyer_home/data/data_source/home_remote_data_source_impl.dart'
    as _i_home_ds_impl;
import 'package:flutter_tdd/features/buyer_home/data/repositories/home_repository_impl.dart'
    as _i_home_repo_impl;
import 'package:flutter_tdd/features/buyer_home/domain/repositories/home_repository.dart'
    as _i_home_repo;
import 'package:flutter_tdd/features/buyer_home/domain/use_cases/get_home_use_case.dart'
    as _i_home_get;
import 'package:flutter_tdd/features/buyer_home/domain/use_cases/add_to_cart_use_case.dart'
    as _i_home_cart;
import 'package:flutter_tdd/features/buyer_home/domain/use_cases/toggle_favorite_use_case.dart'
    as _i_home_fav;
import 'package:flutter_tdd/features/catalog/data/data_source/catalog_remote_data_source.dart'
    as _i_cat_ds;
import 'package:flutter_tdd/features/catalog/data/data_source/catalog_remote_data_source_impl.dart'
    as _i_cat_ds_impl;
import 'package:flutter_tdd/features/catalog/data/repositories/catalog_repository_impl.dart'
    as _i_cat_repo_impl;
import 'package:flutter_tdd/features/catalog/domain/repositories/catalog_repository.dart'
    as _i_cat_repo;
import 'package:flutter_tdd/features/catalog/domain/use_cases/get_products_use_case.dart'
    as _i_cat_get;
import 'package:flutter_tdd/features/catalog/domain/use_cases/get_suggestions_use_case.dart'
    as _i_cat_suggest;
import 'package:flutter_tdd/features/catalog/domain/use_cases/search_products_use_case.dart'
    as _i_cat_search;
import 'package:flutter_tdd/features/seller_payouts/data/data_source/seller_payouts_remote_data_source.dart'
    as _i_pay_ds;
import 'package:flutter_tdd/features/seller_payouts/data/data_source/seller_payouts_remote_data_source_impl.dart'
    as _i_pay_ds_impl;
import 'package:flutter_tdd/features/seller_payouts/data/repositories/seller_payouts_repository_impl.dart'
    as _i_pay_repo_impl;
import 'package:flutter_tdd/features/seller_payouts/domain/repositories/seller_payouts_repository.dart'
    as _i_pay_repo;
import 'package:flutter_tdd/features/seller_payouts/domain/use_cases/get_payouts_use_case.dart'
    as _i_pay_get;
import 'package:flutter_tdd/features/seller_payouts/domain/use_cases/get_transactions_use_case.dart'
    as _i_pay_txn;
import 'package:flutter_tdd/features/seller_payouts/domain/use_cases/request_withdrawal_use_case.dart'
    as _i_pay_withdraw;
import 'package:flutter_tdd/features/seller_payouts/presentation/manager/payouts_bloc/payouts_bloc.dart'
    as _i_pay_bloc;
import 'package:flutter_tdd/features/seller_payouts/presentation/manager/transaction_list_bloc/transaction_list_bloc.dart'
    as _i_txn_bloc;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.factory<_i940.ShareServices>(() => _i940.ShareServices());
    gh.factory<_i323.AppFileService>(() => _i323.AppFileService());
    gh.factory<_i577.PermissionServices>(() => _i577.PermissionServices());
    gh.factory<_i39.LoginCubit>(() => _i39.LoginCubit());
    gh.factory<_i198.CompleteProfileCubit>(() => _i198.CompleteProfileCubit());
    gh.factory<_i1041.RoleSelectionCubit>(() => _i1041.RoleSelectionCubit());
    gh.factory<_i513.ChartPeriodCubit>(() => _i513.ChartPeriodCubit());
    gh.singleton<_i934.LoadingHelper>(() => _i934.LoadingHelper());
    gh.lazySingleton<_i407.NetworkInfoImpl>(() => _i407.NetworkInfoImpl());
    gh.lazySingleton<_i466.DioOptions>(() => _i466.DioOptions());
    gh.lazySingleton<_i974.HandleErrors>(() => _i974.HandleErrors());
    gh.lazySingleton<_i45.HandleRequestBody>(() => _i45.HandleRequestBody());
    gh.lazySingleton<_i893.HandleJsonResponse<dynamic>>(
        () => _i893.HandleJsonResponse<dynamic>());
    gh.lazySingleton<_i627.DioHeader>(() => _i627.DioHeader());
    gh.lazySingleton<_i1065.Patch>(() => _i1065.Patch());
    gh.lazySingleton<_i20.Post>(() => _i20.Post());
    gh.lazySingleton<_i146.Delete>(() => _i146.Delete());
    gh.lazySingleton<_i687.Get>(() => _i687.Get());
    gh.lazySingleton<_i106.Put>(() => _i106.Put());
    gh.lazySingleton<_i798.GenericHttpImpl<dynamic>>(
        () => _i798.GenericHttpImpl<dynamic>());
    gh.lazySingleton<_i769.GlobalContext>(() => _i769.GlobalContext());
    gh.lazySingleton<_i443.GlobalNotification>(
        () => _i443.GlobalNotification());
    gh.lazySingleton<_i652.Utilities>(() => _i652.Utilities());
    gh.lazySingleton<_i670.OnboardingLocalDataSource>(
        () => const _i670.OnboardingLocalDataSourceImpl());
    gh.factory<_i958.SellerDashboardRemoteDataSource>(
        () => _i719.SellerDashboardRemoteDataSourceImpl());
    gh.factory<_i116.SellerProductsRemoteDataSource>(
        () => _i21.SellerProductsRemoteDataSourceImpl());
    gh.lazySingleton<_i101.SplashRemoteDataSource>(
        () => _i101.SplashRemoteDataSourceImpl(gh<_i687.Get>()));
    gh.factory<_i736.IsOnboardingCompleteUseCase>(() =>
        _i736.IsOnboardingCompleteUseCase(
            gh<_i670.OnboardingLocalDataSource>()));
    gh.factory<_i292.SaveOnboardingCompleteUseCase>(() =>
        _i292.SaveOnboardingCompleteUseCase(
            gh<_i670.OnboardingLocalDataSource>()));
    gh.factory<_i468.SellerDashboardRepository>(() =>
        _i73.SellerDashboardRepositoryImpl(
            gh<_i958.SellerDashboardRemoteDataSource>()));
    gh.factory<_i251.OnboardingCubit>(
        () => _i251.OnboardingCubit(gh<_i292.SaveOnboardingCompleteUseCase>()));
    gh.factory<_i883.ValidateSessionUseCase>(
        () => _i883.ValidateSessionUseCase(gh<_i101.SplashRemoteDataSource>()));
    gh.factory<_i743.SellerProductsRepository>(() =>
        _i479.SellerProductsRepositoryImpl(
            gh<_i116.SellerProductsRemoteDataSource>()));
    gh.factory<_i911.SplashCubit>(() => _i911.SplashCubit(
          gh<_i883.ValidateSessionUseCase>(),
          gh<_i736.IsOnboardingCompleteUseCase>(),
        ));
    gh.factory<_i493.GetDashboardUseCase>(
        () => _i493.GetDashboardUseCase(gh<_i468.SellerDashboardRepository>()));
    gh.factory<_i16.ConfirmOrderUseCase>(
        () => _i16.ConfirmOrderUseCase(gh<_i468.SellerDashboardRepository>()));
    gh.factory<_i218.UpdateOrderStatusUseCase>(() =>
        _i218.UpdateOrderStatusUseCase(gh<_i468.SellerDashboardRepository>()));
    gh.factory<_i227.GetOrderDetailsUseCase>(() =>
        _i227.GetOrderDetailsUseCase(gh<_i468.SellerDashboardRepository>()));
    gh.factory<_i500.DeleteProductUseCase>(
        () => _i500.DeleteProductUseCase(gh<_i743.SellerProductsRepository>()));
    gh.factory<_i605.GetCategoriesUseCase>(
        () => _i605.GetCategoriesUseCase(gh<_i743.SellerProductsRepository>()));
    gh.factory<_i811.AddProductUseCase>(
        () => _i811.AddProductUseCase(gh<_i743.SellerProductsRepository>()));
    gh.factory<_i154.BulkImportUseCase>(
        () => _i154.BulkImportUseCase(gh<_i743.SellerProductsRepository>()));
    gh.factory<_i31.GetSellerProductsUseCase>(() =>
        _i31.GetSellerProductsUseCase(gh<_i743.SellerProductsRepository>()));
    gh.factory<_i653.EditProductUseCase>(
        () => _i653.EditProductUseCase(gh<_i743.SellerProductsRepository>()));
    gh.factory<_i472.ProductListBloc>(() => _i472.ProductListBloc(
          gh<_i31.GetSellerProductsUseCase>(),
          gh<_i500.DeleteProductUseCase>(),
        ));
    gh.factory<_i1038.SellerDashboardBloc>(() => _i1038.SellerDashboardBloc(
          gh<_i493.GetDashboardUseCase>(),
          gh<_i16.ConfirmOrderUseCase>(),
        ));
    gh.factory<_i136.AddEditProductCubit>(() => _i136.AddEditProductCubit(
          gh<_i811.AddProductUseCase>(),
          gh<_i653.EditProductUseCase>(),
          gh<_i743.SellerProductsRepository>(),
        ));
    // ── Seller Inventory ─────────────────────────────────────────────────────
    gh.factory<_i_inv_ds.SellerInventoryRemoteDataSource>(
      () => _i_inv_ds_impl.SellerInventoryRemoteDataSourceImpl(),
    );
    gh.factory<_i_inv_repo.SellerInventoryRepository>(
      () => _i_inv_repo_impl.SellerInventoryRepositoryImpl(
        gh<_i_inv_ds.SellerInventoryRemoteDataSource>(),
      ),
    );
    gh.factory<_i_inv_get.GetInventoryUseCase>(
      () => _i_inv_get.GetInventoryUseCase(
        gh<_i_inv_repo.SellerInventoryRepository>(),
      ),
    );
    gh.factory<_i_inv_update.UpdateStockUseCase>(
      () => _i_inv_update.UpdateStockUseCase(
        gh<_i_inv_repo.SellerInventoryRepository>(),
      ),
    );
    gh.factory<_i_inv_bulk.BulkUpdateStockUseCase>(
      () => _i_inv_bulk.BulkUpdateStockUseCase(
        gh<_i_inv_repo.SellerInventoryRepository>(),
      ),
    );
    gh.factory<_i_inv_bloc.InventoryBloc>(
      () => _i_inv_bloc.InventoryBloc(
        gh<_i_inv_get.GetInventoryUseCase>(),
        gh<_i_inv_update.UpdateStockUseCase>(),
        gh<_i_inv_bulk.BulkUpdateStockUseCase>(),
      ),
    );
    // ── Seller Payouts ───────────────────────────────────────────────────────
    gh.factory<_i_pay_ds.SellerPayoutsRemoteDataSource>(
      () => _i_pay_ds_impl.SellerPayoutsRemoteDataSourceImpl(),
    );
    gh.factory<_i_pay_repo.SellerPayoutsRepository>(
      () => _i_pay_repo_impl.SellerPayoutsRepositoryImpl(
        gh<_i_pay_ds.SellerPayoutsRemoteDataSource>(),
      ),
    );
    gh.factory<_i_pay_get.GetPayoutsUseCase>(
      () => _i_pay_get.GetPayoutsUseCase(
        gh<_i_pay_repo.SellerPayoutsRepository>(),
      ),
    );
    gh.factory<_i_pay_txn.GetTransactionsUseCase>(
      () => _i_pay_txn.GetTransactionsUseCase(
        gh<_i_pay_repo.SellerPayoutsRepository>(),
      ),
    );
    gh.factory<_i_pay_withdraw.RequestWithdrawalUseCase>(
      () => _i_pay_withdraw.RequestWithdrawalUseCase(
        gh<_i_pay_repo.SellerPayoutsRepository>(),
      ),
    );
    gh.factory<_i_pay_bloc.PayoutsBloc>(
      () => _i_pay_bloc.PayoutsBloc(
        gh<_i_pay_get.GetPayoutsUseCase>(),
        gh<_i_pay_withdraw.RequestWithdrawalUseCase>(),
      ),
    );
    gh.factory<_i_txn_bloc.TransactionListBloc>(
      () => _i_txn_bloc.TransactionListBloc(
        gh<_i_pay_txn.GetTransactionsUseCase>(),
      ),
    );
    // ── Buyer Home ───────────────────────────────────────────────────────────
    gh.factory<_i_home_ds.HomeRemoteDataSource>(
      () => _i_home_ds_impl.HomeRemoteDataSourceImpl(),
    );
    gh.factory<_i_home_repo.HomeRepository>(
      () => _i_home_repo_impl.HomeRepositoryImpl(
        gh<_i_home_ds.HomeRemoteDataSource>(),
      ),
    );
    gh.factory<_i_home_get.GetHomeUseCase>(
      () => _i_home_get.GetHomeUseCase(
        gh<_i_home_repo.HomeRepository>(),
      ),
    );
    gh.factory<_i_home_cart.AddToCartUseCase>(
      () => _i_home_cart.AddToCartUseCase(
        gh<_i_home_repo.HomeRepository>(),
      ),
    );
    gh.factory<_i_home_fav.ToggleFavoriteUseCase>(
      () => _i_home_fav.ToggleFavoriteUseCase(
        gh<_i_home_repo.HomeRepository>(),
      ),
    );
    // ── Catalog ──────────────────────────────────────────────────────────────
    gh.factory<_i_cat_ds.CatalogRemoteDataSource>(
      () => _i_cat_ds_impl.CatalogRemoteDataSourceImpl(),
    );
    gh.factory<_i_cat_repo.CatalogRepository>(
      () => _i_cat_repo_impl.CatalogRepositoryImpl(
        gh<_i_cat_ds.CatalogRemoteDataSource>(),
      ),
    );
    gh.factory<_i_cat_get.GetProductsUseCase>(
      () => _i_cat_get.GetProductsUseCase(
        gh<_i_cat_repo.CatalogRepository>(),
      ),
    );
    gh.factory<_i_cat_search.SearchProductsUseCase>(
      () => _i_cat_search.SearchProductsUseCase(
        gh<_i_cat_repo.CatalogRepository>(),
      ),
    );
    gh.factory<_i_cat_suggest.GetSuggestionsUseCase>(
      () => _i_cat_suggest.GetSuggestionsUseCase(
        gh<_i_cat_repo.CatalogRepository>(),
      ),
    );
    return this;
  }
}
