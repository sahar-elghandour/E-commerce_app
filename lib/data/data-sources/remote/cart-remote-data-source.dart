import '../../../domain/entities/response/add-cart-response.dart';
import '../../../domain/entities/response/get-cart-response.dart';

abstract class CartRemoteDataSource{
  Future<AddCartResponset> addCart(String productId);
  Future<GetCartResponse> getItemsCart();
  Future<GetCartResponse> deleteItemsItemsInCart(String productId);
  Future<GetCartResponse> updateCountInCart(String productId , int count);
}