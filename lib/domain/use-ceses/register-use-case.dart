
import 'package:injectable/injectable.dart';
import 'package:testt/domain/entities/request/register-request-dto.dart';

import '../entities/response/auth-response-dto.dart';
import '../repositories/auth-repository.dart';
@injectable
class RegisterUseCase{

  AuthRepository authRepository;
  RegisterUseCase({required this.authRepository});

  Future<AuthResponseDto> invoke(RegisterRequestDto registerRequest){

    return authRepository.register (registerRequest);

  }

}