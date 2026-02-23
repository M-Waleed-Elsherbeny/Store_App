import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/core/constants/api_constants.dart';
import 'package:store_app/core/services/dio_service.dart';
import 'package:store_app/features/auth/data/cubit/login_states.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitialState());
  DioService dioService = DioService();

  Future<void> login({required String username, required String password}) async {
    emit(LoginLoadingState());
    try {
      final response = await dioService.post(
        endpoint: ApiConstants.loginEndpoint,
        data: {"username": username, "password": password},
      );
      if (response.statusCode == 200) {
        emit(LoginSuccessState());
      } else {
        emit(LoginErrorState(errorMsg: response.statusMessage!));
      }
    } catch (e) {
      emit(LoginErrorState(errorMsg: e.toString()));
    }
  }
}
