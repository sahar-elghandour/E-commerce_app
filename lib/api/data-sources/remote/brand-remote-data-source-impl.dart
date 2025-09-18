import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:testt/api/mapper/category-mapper.dart';
import 'package:testt/core/exception/app-exception.dart';
import 'package:testt/data/data-sources/remote/category-remote-data-source.dart';
import 'package:testt/domain/entities/response/category.dart';

import '../../../data/data-sources/remote/brand-remote-data-source.dart';
import '../../web-services.dart';



@Injectable(as:BrandRemoteDataSource)
class BrandRemoteDataSourceImpl implements BrandRemoteDataSource{

  WebServices webServices;
  BrandRemoteDataSourceImpl({required this.webServices});

  @override
  Future<List<Category>?> getAllBrands() async {
    try{
      var brandResponse = await webServices.getAllBrands();
      //todo: CategoryDto => Category
      return brandResponse.data?.map((categoryDto) => categoryDto.toCategory()).toList()??[];

    }on DioException catch(e){
      String message =(e.error as AppException).message;
      throw ServerException(message: message);

    }

  }



}


