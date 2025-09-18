import 'package:injectable/injectable.dart';
import 'package:testt/data/data-sources/remote/category-remote-data-source.dart';
import 'package:testt/data/data-sources/remote/product-remote-data-source.dart';
import 'package:testt/domain/entities/response/category.dart';
import 'package:testt/domain/entities/response/product.dart';
import 'package:testt/domain/repositories/category/category-repository.dart';
import 'package:testt/domain/repositories/products/product-repository.dart';
@Injectable(as:ProductRepository)
class ProductRepositoryImpl implements ProductRepository{
  ProductRemoteDataSource remoteDataSource;
  ProductRepositoryImpl({required this.remoteDataSource});


  @override
  Future<List<Product>?> getAllProducts() {
    return remoteDataSource.getAllProducts();
  }


}