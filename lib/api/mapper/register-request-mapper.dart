import '../../domain/entities/request/register-request-dto.dart';
import '../model/request/register-request.dart';

extension RegisterRequestMapper on RegisterRequestDto{

  RegisterRequest toRegisterRequest() {
    return RegisterRequest(

        password: password,
        email: email,
        rePassword: rePassword,
        phone: phone,

        name: name

    );
  }
}