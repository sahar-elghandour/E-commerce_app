import 'package:testt/domain/entities/response/category.dart';

abstract class CategoryRepository{
  Future<List<Category>?> getAllCategories();
}