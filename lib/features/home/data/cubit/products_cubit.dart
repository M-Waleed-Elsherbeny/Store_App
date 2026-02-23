import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/core/constants/api_constants.dart';
import 'package:store_app/core/services/dio_service.dart';
import 'package:store_app/features/home/data/cubit/products_state.dart';
import 'package:store_app/features/home/data/models/products_model.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit() : super(ProductsInitial());
  late DioService dioService;
  List<ProductsModel> products = [];

  Future<void> getAllProducts() async {
    emit(GetAllProductsLoading());
    try {
      final response = await dioService.get(endpoint: ApiConstants.allProductsEndpoint);
      if (response.statusCode == 200) {
        products.clear();
        products.add(ProductsModel.fromJson(response.data["data"]));
        emit(GetAllProductsSuccess(products: products));
      } else {
        emit(GetAllProductsError(errorMsg: response.statusMessage!));
      }
    } catch (e) {
      emit(GetAllProductsError(errorMsg: e.toString()));
    }
  }
}
