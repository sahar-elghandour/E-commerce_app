import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:testt/api/mapper/category-mapper.dart';
import 'package:testt/core/exception/app-exception.dart';
import 'package:testt/data/data-sources/remote/category-remote-data-source.dart';
import 'package:testt/domain/entities/response/category.dart';

import '../../web-services.dart';


@Injectable(as:CategoryRemoteDataSource)
class CategoryRemoteDataSourceImpl implements CategoryRemoteDataSource{

  WebServices webServices;
  CategoryRemoteDataSourceImpl({required this.webServices});

@override
Future<List<Category>?> getAllCategories() async {
  try{

    var categoryResponse = await webServices.getAllCategories();

    //todo: CategoryDto => Category
    return categoryResponse.data?.map((categoryDto) => categoryDto.toCategory()).toList()??[];

  }on DioException catch(e){
    String message =(e.error as AppException).message;
    throw ServerException(message: message);

  }


}


}