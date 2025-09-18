import 'package:testt/domain/entities/request/login-request-dto.dart';
import 'package:testt/domain/entities/request/register-request-dto.dart';
import 'package:testt/domain/entities/response/auth-response-dto.dart';

abstract class AuthRepository {
  Future<AuthResponseDto> login(LoginRequestDto loginRequest);
  Future<AuthResponseDto> register(RegisterRequestDto registerRequest);
}