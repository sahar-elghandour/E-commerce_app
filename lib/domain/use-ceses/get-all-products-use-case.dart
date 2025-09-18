import 'package:injectable/injectable.dart';
import 'package:testt/domain/entities/response/product.dart';
import 'package:testt/domain/repositories/products/product-repository.dart';

@injectable
class GetAllProductsUseCase{
  final ProductRepository productRepository;

  GetAllProductsUseCase({required this.productRepository});

  Future<List<Product>?> invoke(){

    return productRepository.getAllProducts();

  }

}