import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/exception/app-exception.dart';
import '../../../../../domain/entities/request/login-request-dto.dart';
import '../../../../../domain/use-ceses/login-use-case.dart';
import '../../states/auth-states.dart';
@injectable
class LoginViewModel extends Cubit<AuthStates> {

  LoginUseCase loginUseCase;

  LoginViewModel({required this.loginUseCase}) : super(AuthInitialState());

 //todo: hold data handle logic

  var formkey = GlobalKey<FormState>();

  Future<void> login({required String email,required String password}) async {
    if (formkey.currentState?.validate() == true) {
      try {
        emit(AuthLoadingState());

        var loginRequest = LoginRequestDto(email: email, password: password);

        var response = await loginUseCase.invoke(loginRequest);

        emit(AuthSuccessState(authResponse: response));
      } on AppException catch (e) {
        emit(AuthErrorState(message: e.message));
      } on DioException catch (e) {
        final message = (e.error is AppException)

            ? (e.error as AppException).message :

        'unExpected error occurred';

        emit(AuthErrorState(message: message));
      }
    }
  }
}