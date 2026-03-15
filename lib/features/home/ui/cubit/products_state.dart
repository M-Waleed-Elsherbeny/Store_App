import 'package:store_app/features/home/data/models/products_model.dart';

abstract class ProductsState {}

class ProductsInitial extends ProductsState {}

class GetAllProductsLoading extends ProductsState {}

class GetAllProductsSuccess extends ProductsState {
  List<ProductsModel> products;
  GetAllProductsSuccess({required this.products});
}

class GetAllProductsError extends ProductsState {
  final String errorMsg;
  GetAllProductsError({required this.errorMsg});
}
