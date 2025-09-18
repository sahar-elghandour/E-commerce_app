
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:testt/api/web-services.dart';
import 'package:testt/domain/entities/response/get-products.dart';
import 'package:testt/domain/use-ceses/delete-items-in-cart-use-case.dart';
import 'package:testt/domain/use-ceses/get-items-cart-use-case.dart';
import 'package:testt/domain/use-ceses/update-counts-in-cart-use-case.dart';
import 'package:testt/feature/UI/home/cart/cubit/cart-states.dart';

import '../../../../../core/exception/app-exception.dart';
import '../../../../../domain/use-ceses/add-to-cart-use-case.dart';

@injectable
class CartViewModel extends Cubit<CartStates> {

  AddToCartUseCase addToCartUseCase;
  GetItemsCartUseCase getItemsCartUseCase;
  DeleteItemsInCartUseCase deleteItemsInCartUseCase;
  UpdateCountsInCartUseCase updateCountsInCartUseCase;

  CartViewModel({required this.updateCountsInCartUseCase,required this.deleteItemsInCartUseCase,required this.addToCartUseCase,required this.getItemsCartUseCase}) : super (CartInitialState());

  int numOfCartItems = 0;
  List<GetProducts> productsList=[];
  static CartViewModel get(context)=>BlocProvider.of<CartViewModel>(context);

  Future<void> addToCart(String productId, {int count = 1}) async {
    try {
      emit(AddCartLoadingState());

      GetProducts? existingProduct;
      try {
        existingProduct = productsList.firstWhere(
              (item) => item.product?.id == productId,
        );
      } catch (e) {
        existingProduct = null;
      }

      if (existingProduct != null) {

        final newCount = (existingProduct.count ?? 0) + count;
        await updateCart(productId, newCount);
      } else {

        var addCartResponse = await addToCartUseCase.invoke(productId);
        numOfCartItems = addCartResponse.numOfCartItems ?? 0;

        if (count > 1) {
          await updateCart(productId, count);
        }
      }

      await getItemsCart();

      emit(AddCartSuccessState(numOfCartItems: numOfCartItems));
    } on AppException catch (e) {
      emit(AddCartErrorState(message: e.message));
    }
  }


  Future<void> getItemsCart() async {
    try {
      emit(GetCartLoadingState());
      var getCartResponse = await getItemsCartUseCase.invoke();
      numOfCartItems = getCartResponse.numOfCartItems ?? 0;

      productsList = getCartResponse.data?.products ?? [];

      emit(GetCartSuccessState(getCart: getCartResponse.data!));
    } on AppException catch (e) {
      emit(GetCartErrorState(message: e.message));
    }
  }

  Future<void> deleteCart(String productId) async {
    try {
      var deleteCartResponse = await deleteItemsInCartUseCase.invoke(productId);
      numOfCartItems = deleteCartResponse.numOfCartItems ?? 0;
      productsList = deleteCartResponse.data?.products ?? [];
      emit(GetCartSuccessState(getCart: deleteCartResponse.data!,message: "Deleted items successfully"));
    } on AppException catch (e) {
      emit(GetCartErrorState(message: e.message));
    }
  }


  Future<void> updateCart(String productId,int count) async {
    try {
      var updateCartResponse = await updateCountsInCartUseCase.invoke(productId, count);
     // numOfCartItems = updateCartResponse.numOfCartItems ?? 0;
       productsList = updateCartResponse.data?.products ?? [];
      emit(GetCartSuccessState(getCart: updateCartResponse.data!,message: "Updated count successfully"));
    } on AppException catch (e) {
      emit(GetCartErrorState(message: e.message));
    }
  }
}