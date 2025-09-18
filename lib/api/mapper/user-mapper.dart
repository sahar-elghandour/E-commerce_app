
import '../../domain/entities/response/user-dto.dart';
import '../model/response/user.dart';

extension UserMapper on User{

  UserDto toUserDto() {

    return UserDto (name: name, email: email);

  }

}