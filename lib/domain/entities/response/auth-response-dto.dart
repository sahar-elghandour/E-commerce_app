import 'package:testt/domain/entities/response/user-dto.dart';

class AuthResponseDto{
  UserDto? userDto;
  String? token;
  AuthResponseDto({required this.token,required this.userDto});
}