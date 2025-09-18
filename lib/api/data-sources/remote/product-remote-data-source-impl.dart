import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:testt/api/mapper/category-mapper.dart';
import 'package:testt/api/mapper/product-mapper.dart';
import 'package:testt/core/exception/app-exception.dart';
import 'package:testt/data/data-sources/remote/category-remote-data-source.dart';
import 'package:testt/data/data-sources/remote/product-remote-data-source.dart';
import 'package:testt/domain/entities/response/category.dart';
import 'package:testt/domain/entities/response/product.dart';

import '../../web-services.dart';

@Injectable(as:ProductRemoteDataSource)
class ProductRemoteDataSourceImpl implements ProductRemoteDataSource{

  WebServices webServices;
  ProductRemoteDataSourceImpl({required this.webServices});



  @override
  Future<List<Product>?> getAllProducts() async {
    try{

      var productResponse = await webServices.getAllProducts();

      //todo: ProductDto => Product
      return productResponse.data?.map((productDto) => productDto.toProduct()).toList()??[];

    }on DioException catch(e){
      String message =(e.error as AppException).message;
      throw ServerException(message: message);

    }
  }


}