import 'package:injectable/injectable.dart';
import 'package:testt/data/data-sources/remote/auth-remote-data-source.dart';
import 'package:testt/domain/entities/request/login-request-dto.dart';
import 'package:testt/domain/entities/request/register-request-dto.dart';
import 'package:testt/domain/entities/response/auth-response-dto.dart';
import 'package:testt/domain/repositories/auth-repository.dart';
@Injectable(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository{
  AuthRemoteDataSource authRemoteDataSource;
  AuthRepositoryImpl({required this.authRemoteDataSource});
  @override
  Future<AuthResponseDto> login(LoginRequestDto loginRequest) {
    return authRemoteDataSource.login(loginRequest);
  }

  @override
  Future<AuthResponseDto> register(RegisterRequestDto registerRequest) {
    return authRemoteDataSource.register(registerRequest);
  }
  
}