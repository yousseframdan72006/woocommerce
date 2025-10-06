import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_project/core/networking/api_result.dart';
import 'package:new_project/features/authentication/login/cubit/login_state.dart';
import 'package:new_project/features/authentication/login/data/models/login_request_body.dart';
import 'package:new_project/features/authentication/login/data/models/login_response_body.dart';
import 'package:new_project/features/authentication/login/data/repos/login_repo.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo _loginRepo;
  LoginCubit(this._loginRepo) : super(LoginState.initial());
  void emitLoginState(LoginRequestBody loginRequestBody) async {
    emit(const LoginState.loading());
    final response = await _loginRepo.login(loginRequestBody);
    response.when(
      success: (loginresponse) {
        emit(LoginState.success(loginresponse));
      },
      failure: (error) {
        emit(LoginState.error(error: error));
      },
    );
  }
}
