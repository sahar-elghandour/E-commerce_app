import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:testt/domain/use-ceses/get-all-brands-use-case.dart';
import 'package:testt/domain/use-ceses/get-all-categories-use-case.dart';
import 'package:testt/domain/use-ceses/get-all-products-use-case.dart';
import 'package:testt/feature/UI/home/tabs/home-tab/cubit/home-tab-states.dart';
import 'package:testt/feature/UI/home/tabs/products-tab/cubit/product-tab-states.dart';

import '../../../../../../core/exception/app-exception.dart';
import '../../../../../../core/utils/app-assets.dart';
@injectable
class ProductTabViewModel extends Cubit<ProductTabStates> {
  GetAllProductsUseCase getAllProductsUseCase;

  ProductTabViewModel({ required this.getAllProductsUseCase})
      :super(ProductLoadingState());

  void getProducts() async {
    try {
      emit(ProductLoadingState());
      var productsList = await getAllProductsUseCase.invoke();
      emit(ProductSuccessState(productList: productsList));
    } on AppException catch (e) {
      emit(ProductErrorState(message: e.message));
    }
  }





}

