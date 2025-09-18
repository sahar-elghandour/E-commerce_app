import 'package:testt/domain/entities/response/add-cart-response.dart';
import 'package:testt/domain/entities/response/get-cart-response.dart';

abstract class CartRepository{
  Future<AddCartResponset> addCart(String productId);
  Future<GetCartResponse> getItemsCart();
  Future<GetCartResponse> deleteItemsItemsInCart(String productId);
  Future<GetCartResponse> updateCountInCart(String productId , int count);
}