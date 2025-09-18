import 'package:testt/api/mapper/get-products-mapper.dart';

import '../../domain/entities/response/get-cart.dart';
import '../model/response/cart/get-cart/get-cart-dto.dart';

extension GetCartMapper on GetCartDto{

  GetCart toGetCart() {
    return GetCart(

        id: id,
        cartOwner: cartOwner,
        totalCartPrice: totalCartPrice,
        v: v,

        products: products?.map((getProductDto) =>getProductDto.toGetProducts()).toList() ?? []

    );
  }
}