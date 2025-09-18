import 'package:testt/domain/entities/response/add-cart.dart';

class AddCartResponset {

  final String? status;

  final String? message;

  final int? numOfCartItems;

  final String? cartId;

  final AddCart? data;

  AddCartResponset({
    this.status,
    this.message,
    this.numOfCartItems,
    this.cartId,
    this.data,
  });


}