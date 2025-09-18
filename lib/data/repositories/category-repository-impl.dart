import 'package:injectable/injectable.dart';
import 'package:testt/data/data-sources/remote/category-remote-data-source.dart';
import 'package:testt/domain/entities/response/category.dart';
import 'package:testt/domain/repositories/category/category-repository.dart';
@Injectable(as:CategoryRepository)
class CategoryRepositoryImpl implements CategoryRepository{
  CategoryRemoteDataSource remoteDataSource;
  CategoryRepositoryImpl({required this.remoteDataSource});
  @override
  Future<List<Category>?> getAllCategories() {
    return remoteDataSource.getAllCategories();
  }

}