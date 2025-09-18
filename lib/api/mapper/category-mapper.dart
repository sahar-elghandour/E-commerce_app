import '../../domain/entities/response/category.dart';
import '../model/response/common/category-dto.dart';

extension CategoryMapper on CategoryDto{

  Category toCategory() {
    return Category(

        image: image,

        id: id,

        slug: slug,

        name: name

    );
  }
}
