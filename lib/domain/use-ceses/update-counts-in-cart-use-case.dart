import 'package:injectable/injectable.dart';
import 'package:testt/domain/entities/response/add-cart-response.dart';
import 'package:testt/domain/entities/response/get-cart-response.dart';
import 'package:testt/domain/repositories/cart/cart-repository.dart';
@injectable
class UpdateCountsInCartUseCase{
  CartRepository cartRepository;
  UpdateCountsInCartUseCase({required this.cartRepository});

  Future<GetCartResponse> invoke(String productId,int count){
    return cartRepository.updateCountInCart(productId, count);
  }
}