
import '../../../domain/entities/request/login-request-dto.dart';
import '../../../domain/entities/request/register-request-dto.dart';
import '../../../domain/entities/response/auth-response-dto.dart';
import '../../../domain/entities/response/user-dto.dart';

abstract class AuthRemoteDataSource{

  Future<AuthResponseDto> login(LoginRequestDto loginRequest);
  Future<AuthResponseDto> register(RegisterRequestDto registerRequest);

}