import 'package:testt/api/mapper/add-cart-mapper.dart';
import 'package:testt/api/model/response/cart/add-cart-response-dto.dart';
import 'package:testt/domain/entities/response/add-cart-response.dart';

extension AddCartResponseMapper on AddCartResponsetDto{
  AddCartResponset toAddCartResponse(){
    return AddCartResponset(

        status: status,

        numOfCartItems: numOfCartItems,

        data:data!.toAddCart(),

        cartId: cartId,

        message: message

    );
  }
}