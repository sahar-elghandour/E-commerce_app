
import 'package:testt/api/mapper/category-mapper.dart';
import 'package:testt/api/mapper/sub-category-mapper.dart';
import 'package:testt/api/model/response/products/product-dto.dart';
import 'package:testt/api/model/response/products/sub-category-dto.dart';
import 'package:testt/domain/entities/response/product.dart';

extension CategoryMapper on ProductDto{

  Product toProduct() {
    return Product(
      id: id,
      slug: slug,
      subcategory: subcategory?.map((subcategoryDto) => subcategoryDto.toSubCategory(),).toList(),
      ratingsQuantity: ratingsQuantity,
      ratingsAverage: ratingsAverage,
      quantity: quantity,
      sold: sold,
      price: price,
      imageCover: imageCover,
      images: images,
      brand: brand?.toCategory(),
      category: category?.toCategory(),
      title: title,
      description: description,
      createdAt: createdAt

    );
  }
}