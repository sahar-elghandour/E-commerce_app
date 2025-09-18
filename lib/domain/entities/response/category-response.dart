
import 'package:testt/domain/entities/response/category.dart';
import 'package:testt/domain/entities/response/matadata.dart';

class CategoryResponse {

  final int? results;
  final Metadata? metadata;
  final List<Category>? data;

  CategoryResponse ({
    this.results,
    this.metadata,
    this.data,
  });

}
