import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/features/auth/ui/cubit/login_states.dart';
import 'package:store_app/features/auth/data/repo/auth_repo.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthRepo authRepo;
  LoginCubit(this.authRepo) : super(LoginInitialState());

  Future<void> login({required String username, required String password}) async {
    emit(LoginLoadingState());
    try {
      final response = await authRepo.login(
        username: username, password: password,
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
