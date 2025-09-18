import 'package:testt/domain/entities/response/matadata.dart';
import 'package:testt/domain/entities/response/product.dart';

import '../../../api/model/response/common/metadata-dto.dart';
import '../../../api/model/response/products/product-dto.dart';

class ProductResponse{

  final int? results;

  final Metadata? metadata;

  final List<Product>? data;

  ProductResponse ({
    this.results,
    this.metadata,
    this.data,
  });


}