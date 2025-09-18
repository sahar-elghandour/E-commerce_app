import 'package:testt/api/mapper/product-mapper.dart';

import '../../domain/entities/response/get-products.dart';
import '../model/response/cart/get-cart/get-products-dto.dart';

extension GetProductsMapper on GetProductsDto{

  GetProducts toGetProducts(){

    return GetProducts (

        id: id,

        price: price,

        count: count,

        product: product!.toProduct()

    );

  }


}