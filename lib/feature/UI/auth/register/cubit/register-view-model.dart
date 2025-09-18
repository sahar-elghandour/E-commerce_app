import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:testt/domain/entities/request/register-request-dto.dart';

import '../../../../../core/exception/app-exception.dart';
import '../../../../../domain/entities/request/login-request-dto.dart';
import '../../../../../domain/use-ceses/login-use-case.dart';
import '../../../../../domain/use-ceses/register-use-case.dart';
import '../../states/auth-states.dart';
@injectable
class RegisterViewModel extends Cubit<AuthStates> {

  RegisterUseCase registerUseCase;

  RegisterViewModel({required this.registerUseCase}) : super(AuthInitialState());

 //todo: hold data handle logic

  var formkey = GlobalKey<FormState>();

  Future<void> register({required String name,required String phone,required String rePassword,required String email,required String password}) async {
    if (formkey.currentState?.validate() == true) {
      try {
        emit(AuthLoadingState());

        var registerRequest = RegisterRequestDto(name: name, phone: phone, rePassword: rePassword, password: password, email: email);

        var response = await registerUseCase.invoke(registerRequest);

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