import 'package:injectable/injectable.dart';

import '../entities/request/login-request-dto.dart';
import '../entities/response/auth-response-dto.dart';
import '../repositories/auth-repository.dart';
@injectable
class LoginUseCase{

  AuthRepository authRepository;
  LoginUseCase({required this.authRepository});

  Future<AuthResponseDto> invoke(LoginRequestDto loginRequest){

    return authRepository.login (loginRequest);

  }

}