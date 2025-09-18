import 'package:testt/api/mapper/user-mapper.dart';
import 'package:testt/core/exception/app-exception.dart';

import '../../domain/entities/response/auth-response-dto.dart';
import '../model/response/auth-response.dart';

extension AuthResponseMapper on AuthResponse{

  AuthResponseDto toAuthResponseDto(){
    if(user != null &&token!.isNotEmpty&& token !=null){
      return AuthResponseDto(

          userDto: user!.toUserDto(),

          token: token

      );

    }
    throw ServerException(message: "Failed Authentication");

  }

}