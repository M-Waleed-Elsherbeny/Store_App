import 'dart:developer';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/features/home/data/repo/home_repo.dart';
import 'package:store_app/features/home/ui/cubit/products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final HomeRepo homeRepo;
  ProductsCubit(this.homeRepo) : super(ProductsInitial());

  Future<void> getAllProducts() async {
    emit(GetAllProductsLoading());
    try {
      final products = await homeRepo.getAllProducts();
      emit(GetAllProductsSuccess(products: products));
    } catch (e) {
      log(e.toString());
      emit(GetAllProductsError(errorMsg: e.toString()));
    }
  }
}
