import 'package:dio/dio.dart' show DioException;
import 'package:injectable/injectable.dart';
import 'package:testt/api/mapper/add-cart-response-mapper.dart';
import 'package:testt/api/mapper/get-cart-response-mapper.dart';
import 'package:testt/api/model/request/count-request-dto.dart';
import 'package:testt/api/web-services.dart';
import 'package:testt/domain/entities/response/add-cart-response.dart';
import 'package:testt/domain/entities/response/get-cart-response.dart';

import '../../../core/exception/app-exception.dart';
import '../../../core/utils/cache/shared-prefs-utils.dart';
import '../../../data/data-sources/remote/cart-remote-data-source.dart';
import '../../model/request/add-product-request-dto.dart';
@Injectable(as:CartRemoteDataSource )
class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  WebServices webServices;
  CartRemoteDataSourceImpl({required this.webServices});

  Future<AddCartResponset> addCart(String productId) async {
    try{
    AddProductRequestDto productRequest = AddProductRequestDto( productId: productId
    );
    String? token = SharedPrefsUtils.getData(key: 'token') as String?;

    var addCartResponse = await webServices.addToCart(productRequest, token ??'');

//todo: addCartResponseDto => addCartResponse

    return addCartResponse.toAddCartResponse();

    }on DioException catch(e){

    String message = (e.error as AppException).message;

    throw ServerException (message: message);

    }

  }

  @override
  Future<GetCartResponse> getItemsCart() async {
    try{

      String? token = SharedPrefsUtils.getData(key: 'token') as String?;

      var getCartResponse = await webServices.getItemsInCart(token??'');

//todo: getCartResponseDto => getCartResponse

      return getCartResponse.toGetCartResponse();

    }on DioException catch(e){

      String message = (e.error as AppException).message;

      throw ServerException (message: message);

    }
  }

  @override
  Future<GetCartResponse> deleteItemsItemsInCart(String productId) async {
    try{
      String? token = SharedPrefsUtils.getData(key: 'token') as String?;
      var deleteCartResponse = await webServices.deleteItemsInCart(productId, token??'');
    //todo: getCartResponseDto => getCartResponse
      return deleteCartResponse.toGetCartResponse();
    }on DioException catch(e){

      String message = (e.error as AppException).message;

      throw ServerException (message: message);

    }
  }

  @override
  Future<GetCartResponse> updateCountInCart(String productId, int count) async {
    try{
      String? token = SharedPrefsUtils.getData(key: 'token') as String?;
      CountRequestDto countRequest =CountRequestDto(
        count:'$count'
      );
      var updateCartResponse = await webServices.updateCountInCart(productId, token ??'', countRequest);
      //todo: getCartResponseDto => getCartResponse
      return updateCartResponse.toGetCartResponse();
    }on DioException catch(e){

      String message = (e.error as AppException).message;

      throw ServerException (message: message);

    }
  }
}