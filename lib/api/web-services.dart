import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:retrofit/retrofit.dart';
import 'package:testt/api/api-endpoints.dart';
import 'package:testt/api/model/request/add-product-request-dto.dart';
import 'package:testt/api/model/request/count-request-dto.dart';
import 'package:testt/api/model/request/login-request.dart';
import 'package:testt/api/model/request/register-request.dart';
import 'package:testt/api/model/response/auth-response.dart';
import 'package:testt/api/model/response/brands/brand-response-dto.dart';
import 'package:testt/api/model/response/cart/add-cart-response-dto.dart';
import 'package:testt/api/model/response/cart/get-cart/get-cart-response-dto.dart';
import 'package:testt/api/model/response/category/category-response-dto.dart';
import 'package:testt/api/model/response/products/product-response-dto.dart';

part 'web-services.g.dart';

@RestApi(baseUrl: ApiEndpoints.baseUrl)
abstract class WebServices {
  factory WebServices(Dio dio, {String? baseUrl}) = _WebServices;

  @POST(ApiEndpoints.loginApi)
  Future<AuthResponse> login(@Body()LoginRequest loginRequest);

  @POST(ApiEndpoints.registerApi)
  Future<AuthResponse> register(@Body()RegisterRequest registerRequest);

  @GET(ApiEndpoints.categoriesApi)
  Future<CategoryResponseDto> getAllCategories();

  @GET(ApiEndpoints.brandsApi)
  Future<BrandResponseDto> getAllBrands();

  @GET(ApiEndpoints.productsApi)
  Future<ProductResponseDto> getAllProducts();

  @POST(ApiEndpoints.addToCartApi)
  Future<AddCartResponsetDto> addToCart(
      @Body() AddProductRequestDto productRequest,
      @Header('token') String token
      );


  @GET(ApiEndpoints.addToCartApi)
  Future<GetCartResponseDto> getItemsInCart(
      @Header('token') String token
      );

  @DELETE(ApiEndpoints.deleteCartApi)
  Future<GetCartResponseDto> deleteItemsInCart(
      @Path() String productId,
      @Header('token') String token
      );

  @PUT(ApiEndpoints.deleteCartApi)
  Future<GetCartResponseDto> updateCountInCart(
      @Path() String productId,
      @Header('token') String token,
      @Body() CountRequestDto countRequest
      );

}
