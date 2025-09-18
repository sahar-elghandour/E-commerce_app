import 'package:injectable/injectable.dart';
import 'package:testt/domain/entities/response/get-cart-response.dart';

import '../../domain/entities/response/add-cart-response.dart';
import '../../domain/repositories/cart/cart-repository.dart';
import '../data-sources/remote/cart-remote-data-source.dart';

@Injectable(as:CartRepository)

class CartRepositoryImpl implements CartRepository{

CartRemoteDataSource remoteDataSource ;

CartRepositoryImpl({required this.remoteDataSource});

@override

Future<AddCartResponset> addCart(String productId) {

  return remoteDataSource.addCart(productId);

}

  @override
  Future<GetCartResponse> getItemsCart() {
    return remoteDataSource.getItemsCart();
  }

  @override
  Future<GetCartResponse> deleteItemsItemsInCart(String productId) {
    return remoteDataSource.deleteItemsItemsInCart(productId);
  }

  @override
  Future<GetCartResponse> updateCountInCart(String productId, int count) {
    return remoteDataSource.updateCountInCart(productId, count);
  }

}