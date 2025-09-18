
import 'package:testt/domain/entities/response/category.dart';
import 'package:testt/domain/entities/response/matadata.dart';

class BrandResponse {

  final int? results;

  final Metadata? metadata;

  final List<Category>? data;

  BrandResponse ({
    this.results,
    this.metadata,
    this.data,
  });

}

