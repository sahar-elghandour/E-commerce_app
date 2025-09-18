import 'package:testt/domain/entities/response/get-cart.dart';

class GetCartResponse {

  final String? status;

  final int? numOfCartItems;

  final String? cartId;

  final GetCart? data;

  GetCartResponse ({
    this.status,
    this.numOfCartItems,
    this.cartId,
    this.data,
  });


}