import 'package:testt/domain/entities/response/product.dart';

import '../../../../../../domain/entities/response/category.dart';

abstract class ProductTabStates{}
class ProductTabInitialState extends ProductTabStates{}
class ProductLoadingState extends ProductTabStates{}

class ProductErrorState extends ProductTabStates{
  String message;
  ProductErrorState({required this.message});

}

class ProductSuccessState extends ProductTabStates{
  List<Product>? productList;
  ProductSuccessState({required this.productList});

}
