import 'package:injectable/injectable.dart';
import 'package:testt/api/mapper/auth-response-mapper.dart';
import 'package:testt/api/mapper/login-request-mapper.dart';
import 'package:testt/api/mapper/register-request-mapper.dart';
import 'package:testt/api/web-services.dart';
import 'package:testt/data/data-sources/remote/auth-remote-data-source.dart';
import 'package:testt/domain/entities/request/login-request-dto.dart';
import 'package:testt/domain/entities/request/register-request-dto.dart';
import 'package:testt/domain/entities/response/auth-response-dto.dart';
@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource{
  WebServices webServices;
  AuthRemoteDataSourceImpl({required this.webServices});
  @override
  Future<AuthResponseDto> login(LoginRequestDto loginRequest) async {
    //todo: loginRequestDto => loginRequest
    var authResponse = await webServices.login(loginRequest.toLoginRequest());
    //todo: authResponse => authResponseDto
    return authResponse.toAuthResponseDto();
  }

  @override
  Future<AuthResponseDto> register(RegisterRequestDto registerRequest) async {
    //todo: RegisterRequestDto => RegisterRequest
    var authResponse = await webServices.register(registerRequest.toRegisterRequest());
    //todo: AuthResponse => AuthResponseDto
   return authResponse.toAuthResponseDto();
     }

  }
  
