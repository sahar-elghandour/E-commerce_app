import 'package:injectable/injectable.dart';
import 'package:testt/data/data-sources/remote/brand-remote-data-source.dart';
import 'package:testt/data/data-sources/remote/category-remote-data-source.dart';
import 'package:testt/domain/entities/response/category.dart';
import 'package:testt/domain/repositories/category/category-repository.dart';

import '../../domain/repositories/brands/brand-repository.dart';
@Injectable(as:BrandRepository)
class BrandRepositoryImpl implements BrandRepository{
 BrandRemoteDataSource brandRemoteDataSource;
  BrandRepositoryImpl({required this.brandRemoteDataSource});


  @override
  Future<List<Category>?> getAllBrands() {
    return brandRemoteDataSource.getAllBrands();
  }

}