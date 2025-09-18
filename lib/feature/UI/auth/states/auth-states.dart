import '../../../../core/exception/app-exception.dart';
import '../../../../domain/entities/response/auth-response-dto.dart';

sealed class AuthStates{}

class AuthInitialState extends AuthStates{}

class AuthLoadingState extends AuthStates{}

class AuthErrorState extends AuthStates{

  String message;

  AuthErrorState({ required this.message});

}

class AuthSuccessState extends AuthStates{
AuthResponseDto authResponse;

AuthSuccessState({ required this.authResponse});


}