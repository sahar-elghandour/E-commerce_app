
import 'package:testt/domain/entities/response/product.dart';

abstract class ProductRepository{
  Future<List<Product>?> getAllProducts();
}