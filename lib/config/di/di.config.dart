// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:pretty_dio_logger/pretty_dio_logger.dart' as _i528;

import '../../api/data-sources/remote/auth-remote-data-source-impl.dart'
    as _i160;
import '../../api/data-sources/remote/brand-remote-data-source-impl.dart'
    as _i497;
import '../../api/data-sources/remote/cart-remote-data-source-impl.dart'
    as _i1005;
import '../../api/data-sources/remote/category-remote-data-source-impl.dart'
    as _i82;
import '../../api/data-sources/remote/product-remote-data-source-impl.dart'
    as _i1050;
import '../../api/dio/dio-module.dart' as _i965;
import '../../api/web-services.dart' as _i908;
import '../../data/data-sources/remote/auth-remote-data-source.dart' as _i272;
import '../../data/data-sources/remote/brand-remote-data-source.dart' as _i301;
import '../../data/data-sources/remote/cart-remote-data-source.dart' as _i974;
import '../../data/data-sources/remote/category-remote-data-source.dart'
    as _i448;
import '../../data/data-sources/remote/product-remote-data-source.dart'
    as _i197;
import '../../data/repositories/auth-repository-impl.dart' as _i808;
import '../../data/repositories/brand-repository-impl.dart' as _i703;
import '../../data/repositories/cart-repository-impl.dart' as _i250;
import '../../data/repositories/category-repository-impl.dart' as _i892;
import '../../data/repositories/product-repository-impl.dart' as _i89;
import '../../domain/repositories/auth-repository.dart' as _i285;
import '../../domain/repositories/brands/brand-repository.dart' as _i62;
import '../../domain/repositories/cart/cart-repository.dart' as _i108;
import '../../domain/repositories/category/category-repository.dart' as _i574;
import '../../domain/repositories/products/product-repository.dart' as _i561;
import '../../domain/use-ceses/add-to-cart-use-case.dart' as _i239;
import '../../domain/use-ceses/delete-items-in-cart-use-case.dart' as _i537;
import '../../domain/use-ceses/get-all-brands-use-case.dart' as _i1002;
import '../../domain/use-ceses/get-all-categories-use-case.dart' as _i276;
import '../../domain/use-ceses/get-all-products-use-case.dart' as _i486;
import '../../domain/use-ceses/get-items-cart-use-case.dart' as _i785;
import '../../domain/use-ceses/login-use-case.dart' as _i104;
import '../../domain/use-ceses/register-use-case.dart' as _i599;
import '../../domain/use-ceses/update-counts-in-cart-use-case.dart' as _i580;
import '../../feature/UI/auth/login/cubit/login-view-model.dart' as _i1065;
import '../../feature/UI/auth/register/cubit/register-view-model.dart' as _i209;
import '../../feature/UI/home/cart/cubit/cart-view-model.dart' as _i355;
import '../../feature/UI/home/home-screen/cubit/home-screen-view-model.dart'
    as _i333;
import '../../feature/UI/home/tabs/home-tab/cubit/home-tab-view-model.dart'
    as _i11;
import '../../feature/UI/home/tabs/products-tab/cubit/product-tab-view-model.dart'
    as _i274;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final getItModule = _$GetItModule();
    gh.factory<_i333.HomeScreenViewModel>(() => _i333.HomeScreenViewModel());
    gh.singleton<_i361.BaseOptions>(() => getItModule.provideBaseOptions());
    gh.singleton<_i528.PrettyDioLogger>(
      () => getItModule.providePrettyDioLogger(),
    );
    gh.singleton<_i361.Dio>(
      () => getItModule.provideDio(
        gh<_i361.BaseOptions>(),
        gh<_i528.PrettyDioLogger>(),
      ),
    );
    gh.singleton<_i908.WebServices>(
      () => getItModule.provideWebServices(gh<_i361.Dio>()),
    );
    gh.factory<_i448.CategoryRemoteDataSource>(
      () => _i82.CategoryRemoteDataSourceImpl(
        webServices: gh<_i908.WebServices>(),
      ),
    );
    gh.factory<_i574.CategoryRepository>(
      () => _i892.CategoryRepositoryImpl(
        remoteDataSource: gh<_i448.CategoryRemoteDataSource>(),
      ),
    );
    gh.factory<_i197.ProductRemoteDataSource>(
      () => _i1050.ProductRemoteDataSourceImpl(
        webServices: gh<_i908.WebServices>(),
      ),
    );
    gh.factory<_i272.AuthRemoteDataSource>(
      () =>
          _i160.AuthRemoteDataSourceImpl(webServices: gh<_i908.WebServices>()),
    );
    gh.factory<_i974.CartRemoteDataSource>(
      () =>
          _i1005.CartRemoteDataSourceImpl(webServices: gh<_i908.WebServices>()),
    );
    gh.factory<_i301.BrandRemoteDataSource>(
      () =>
          _i497.BrandRemoteDataSourceImpl(webServices: gh<_i908.WebServices>()),
    );
    gh.factory<_i62.BrandRepository>(
      () => _i703.BrandRepositoryImpl(
        brandRemoteDataSource: gh<_i301.BrandRemoteDataSource>(),
      ),
    );
    gh.factory<_i1002.GetAllBrandsUseCase>(
      () => _i1002.GetAllBrandsUseCase(
        brandRepository: gh<_i62.BrandRepository>(),
      ),
    );
    gh.factory<_i285.AuthRepository>(
      () => _i808.AuthRepositoryImpl(
        authRemoteDataSource: gh<_i272.AuthRemoteDataSource>(),
      ),
    );
    gh.factory<_i276.GetAllCategoriesUseCase>(
      () => _i276.GetAllCategoriesUseCase(
        categoryRepository: gh<_i574.CategoryRepository>(),
      ),
    );
    gh.factory<_i11.HomeTabViewModel>(
      () => _i11.HomeTabViewModel(
        getAllBrandsUseCase: gh<_i1002.GetAllBrandsUseCase>(),
        getAllCategoriesUseCase: gh<_i276.GetAllCategoriesUseCase>(),
      ),
    );
    gh.factory<_i561.ProductRepository>(
      () => _i89.ProductRepositoryImpl(
        remoteDataSource: gh<_i197.ProductRemoteDataSource>(),
      ),
    );
    gh.factory<_i108.CartRepository>(
      () => _i250.CartRepositoryImpl(
        remoteDataSource: gh<_i974.CartRemoteDataSource>(),
      ),
    );
    gh.factory<_i104.LoginUseCase>(
      () => _i104.LoginUseCase(authRepository: gh<_i285.AuthRepository>()),
    );
    gh.factory<_i599.RegisterUseCase>(
      () => _i599.RegisterUseCase(authRepository: gh<_i285.AuthRepository>()),
    );
    gh.factory<_i239.AddToCartUseCase>(
      () => _i239.AddToCartUseCase(cartRepository: gh<_i108.CartRepository>()),
    );
    gh.factory<_i785.GetItemsCartUseCase>(
      () =>
          _i785.GetItemsCartUseCase(cartRepository: gh<_i108.CartRepository>()),
    );
    gh.factory<_i537.DeleteItemsInCartUseCase>(
      () => _i537.DeleteItemsInCartUseCase(
        cartRepository: gh<_i108.CartRepository>(),
      ),
    );
    gh.factory<_i580.UpdateCountsInCartUseCase>(
      () => _i580.UpdateCountsInCartUseCase(
        cartRepository: gh<_i108.CartRepository>(),
      ),
    );
    gh.factory<_i1065.LoginViewModel>(
      () => _i1065.LoginViewModel(loginUseCase: gh<_i104.LoginUseCase>()),
    );
    gh.factory<_i486.GetAllProductsUseCase>(
      () => _i486.GetAllProductsUseCase(
        productRepository: gh<_i561.ProductRepository>(),
      ),
    );
    gh.factory<_i274.ProductTabViewModel>(
      () => _i274.ProductTabViewModel(
        getAllProductsUseCase: gh<_i486.GetAllProductsUseCase>(),
      ),
    );
    gh.factory<_i355.CartViewModel>(
      () => _i355.CartViewModel(
        updateCountsInCartUseCase: gh<_i580.UpdateCountsInCartUseCase>(),
        deleteItemsInCartUseCase: gh<_i537.DeleteItemsInCartUseCase>(),
        addToCartUseCase: gh<_i239.AddToCartUseCase>(),
        getItemsCartUseCase: gh<_i785.GetItemsCartUseCase>(),
      ),
    );
    gh.factory<_i209.RegisterViewModel>(
      () =>
          _i209.RegisterViewModel(registerUseCase: gh<_i599.RegisterUseCase>()),
    );
    return this;
  }
}

class _$GetItModule extends _i965.GetItModule {}
