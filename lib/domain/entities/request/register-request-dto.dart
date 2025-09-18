class RegisterRequestDto {

  String? password;
  String? email;
  String? name;
  String? rePassword;
  String? phone;

  RegisterRequestDto({required this.name,required this.phone,required this.rePassword,required this.password, required this.email});
}