import 'package:json_annotation/json_annotation.dart';
import 'package:testt/api/model/response/cart/add-cart-dto.dart';

part 'add-cart-response-dto.g.dart';

@JsonSerializable()
class AddCartResponsetDto {
  @JsonKey(name: "status")
  final String? status;
  @JsonKey(name: "message")
  final String? message;
  @JsonKey(name: "numOfCartItems")
  final int? numOfCartItems;
  @JsonKey(name: "cartId")
  final String? cartId;
  @JsonKey(name: "data")
  final AddCartDto? data;

  AddCartResponsetDto ({
    this.status,
    this.message,
    this.numOfCartItems,
    this.cartId,
    this.data,
  });

  factory AddCartResponsetDto.fromJson(Map<String, dynamic> json) {
    return _$AddCartResponsetDtoFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$AddCartResponsetDtoToJson(this);
  }
}
