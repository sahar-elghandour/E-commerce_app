import '../../domain/entities/response/add-product.dart';
import '../model/response/cart/add-product-dto.dart';

extension AddProductMapper on AddProductDto{

  AddProduct toAddProduct(){

    return AddProduct(

        id: id,

        product: product,

        count:

        count,

        price: price

    );

  }

}