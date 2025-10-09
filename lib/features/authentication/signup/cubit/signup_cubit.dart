import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:new_project/core/networking/api_result.dart';
import 'package:new_project/features/authentication/signup/cubit/signup_state.dart';
import 'package:new_project/features/authentication/signup/data/models/signup_request_body.dart';
import 'package:new_project/features/authentication/signup/data/repo/signup_repo.dart';

class SignupCubit extends Cubit<SignupState> {
  final SignupRepo _signupRepo;

  SignupCubit(this._signupRepo) : super(SignupState.initial());
  void emitSignUpState(SignupRequestBody signupRequestBody) async {
    emit(const SignupState.loading());
    final response = await _signupRepo.signup(signupRequestBody);
    response.when(
      success: (loginResponse) {
        emit(SignupState.success(loginResponse));
      },
      failure: (error) {
        emit(SignupState.error(error: error));
      },
    );
  }
}
