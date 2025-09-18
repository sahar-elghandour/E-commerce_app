import 'package:testt/api/model/request/login-request.dart';

import '../../domain/entities/request/login-request-dto.dart';

extension LoginRequestMapper on LoginRequestDto{
  LoginRequest toLoginRequest(){

    return LoginRequest(

        email: email,

        password: password

    );

  }
}