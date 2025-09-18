import 'package:injectable/injectable.dart';
import 'package:testt/domain/entities/response/add-cart-response.dart';
import 'package:testt/domain/repositories/cart/cart-repository.dart';
@injectable
class AddToCartUseCase{
  CartRepository cartRepository;
  AddToCartUseCase({required this.cartRepository});

  Future<AddCartResponset> invoke(String productId){
    return cartRepository.addCart(productId);
  }
}