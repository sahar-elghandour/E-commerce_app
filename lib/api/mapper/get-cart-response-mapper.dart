import 'package:testt/api/mapper/get-cart-mapper.dart';

import '../../domain/entities/response/get-cart-response.dart';
import '../model/response/cart/get-cart/get-cart-response-dto.dart';

extension GetCartResponseMapper on GetCartResponseDto{

  GetCartResponse toGetCartResponse(){

    return GetCartResponse(

        cartId: cartId,

        data: data!.toGetCart(),

        numOfCartItems: numOfCartItems,

        status: status

    );

  }

}