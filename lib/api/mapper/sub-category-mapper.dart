import 'package:testt/api/model/response/products/sub-category-dto.dart';
import 'package:testt/domain/entities/response/sub-category.dart';

import '../../domain/entities/response/category.dart';
import '../model/response/common/category-dto.dart';

extension SubcategoryMapper on SubcategoryDto{

  Subcategory toSubCategory() {
    return Subcategory(
      category: category,
      slug: slug,
      id: id,
      name: name
    );
  }
}
