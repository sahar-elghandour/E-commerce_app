import 'package:injectable/injectable.dart';
import 'package:testt/domain/repositories/brands/brand-repository.dart';

import '../entities/response/category.dart';
import '../repositories/category/category-repository.dart';
@injectable
class GetAllBrandsUseCase{
  final BrandRepository brandRepository;

  GetAllBrandsUseCase({required this.brandRepository});

  Future<List<Category>?> invoke(){

    return brandRepository.getAllBrands();

  }

}