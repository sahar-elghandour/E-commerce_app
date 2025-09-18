import 'package:testt/api/mapper/add-product-mapper.dart';

import '../../domain/entities/response/add-cart.dart';
import '../model/response/cart/add-cart-dto.dart';

extension  AddCartMapper on AddCartDto{
  AddCart toAddCart() {
    return AddCart(

      id: id,

      products: products?.map((addProductDto) =>addProductDto.toAddProduct()).toList() ?? [],

      v: v,

      totalCartPrice: totalCartPrice,

      cartOwner: cartOwner,

      updatedAt: updatedAt,

      createdAt: createdAt,

    );
  }
}