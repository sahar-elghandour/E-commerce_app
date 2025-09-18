
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testt/api/model/response/auth-response.dart';
import 'package:testt/config/di/di.dart';
import 'package:testt/feature/UI/auth/register/cubit/register-view-model.dart';
import 'package:testt/feature/UI/auth/states/auth-states.dart';

import '../../../../core/utils/app-assets.dart';
import '../../../../core/utils/app-colors.dart';
import '../../../../core/utils/app-routes.dart';
import '../../../../core/utils/app-styles.dart';
import '../../../../core/utils/dialog-utils.dart';
import '../../widgets/custom-elevated-button.dart';
import '../../widgets/custom-text-form-field.dart';


class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {


  TextEditingController emailController =TextEditingController(text:"saharsamir123@gmail.com" );
  TextEditingController nameController =TextEditingController(text:"sahar" );
  TextEditingController rePasswordController =TextEditingController(text:"sahar@123" );
  TextEditingController passwordController =TextEditingController(text: "sahar@123");
  TextEditingController phoneController =TextEditingController(text: "01010700701");
  bool obscure=true;
RegisterViewModel viewModel =getIt<RegisterViewModel>();
  @override
  Widget build(BuildContext context) {

    var width =   MediaQuery.of(context).size.width;
    var height =   MediaQuery.of(context).size.height;
    return BlocListener<RegisterViewModel,AuthStates>(
      bloc:viewModel ,

      listener: (BuildContext context, AuthStates state) {
        if (state is AuthLoadingState) {
          DialogUtils.showLopading(context: context, textLoading: "Waiting...");
        } else if (state is AuthErrorState) {
          DialogUtils.hideLoading(context: context);

          DialogUtils.showMsg(context: context,
              msg: state.message,
              title: 'Error',
              posActionName: 'Ok');
        } else if (state is AuthSuccessState) {
          DialogUtils.hideLoading(context: context);

          DialogUtils.showMsg(context: context,
              msg: 'register Successfully',
              title: 'Success',
              posActionName: 'Ok',posAction: (){
                Navigator.pushReplacementNamed(context, AppRoutes.homeRouteName);
              });
        }
      },
      child: Container(
        decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(AppAssets.registerBg),fit: BoxFit.fill)
        ),
        child: Scaffold(
          backgroundColor: AppColors.transparentColor,
          appBar:AppBar(

            backgroundColor:AppColors.transparentColor,

          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: width*.04),
            child: SingleChildScrollView(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [

                  SizedBox(height: height*.06,),
                  Form( key:viewModel.formkey,
                      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text("Full Name",
                              style:AppStyles.med16white),
                          SizedBox(height: height*.02,),
                          CustomTextFormField(hintText: "name",hintStyle: AppStyles.med16grey
                        , controller: nameController,
                            kerboardType: TextInputType.text,
                            borderSideColor: AppColors.greyColor,
                            validator: (text){
                              if(text ==null || text.trim().isEmpty){
                                return "enter_name";
                              }
                              return null;
                            },),
                          SizedBox(height: height*.02,),
                          Text("Mobile Number",
                              style:AppStyles.med16white),
                          SizedBox(height: height*.02,),
                          CustomTextFormField(hintText:"phone Number",hintStyle:AppStyles.med16grey,
                            controller: phoneController,
                            borderSideColor:AppColors.greyColor,
                            validator: (text){
                              if(text ==null || text.trim().isEmpty){
                                return "enter_password";
                              }
                              if(text.length<11){
                                return "enter valid phone number";
                              }
                              return null;
                            },

                           ) ,SizedBox(height: height*.02,),
                      Text("E-mail address",
                          style:AppStyles.med16white),
                      SizedBox(height: height*.02,)
                          ,CustomTextFormField(hintText:"email",hintStyle: AppStyles.med16grey,
                         controller: emailController,
                            kerboardType: TextInputType.text,
                            borderSideColor:AppColors.greyColor ,
                            validator: (text){
                              if(text ==null || text.trim().isEmpty){
                                return "enter_email";
                              }
                              final bool emailValid =
                              RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                  .hasMatch(emailController.text);
                              if(!emailValid){
                                return "enter_valid_email";
                              }
                              return null;
                            },),
                          SizedBox(height: height*.02,),
                          Text("Password",
                              style:AppStyles.med16white),
                          SizedBox(height: height*.02,),
                          CustomTextFormField(hintText:"password",hintStyle:AppStyles.med16grey,
                            controller: passwordController,
                            validator: (text){
                              if(text ==null || text.trim().isEmpty){
                                return "enter_password";
                              }
                              if(text.length<6){
                                return "enter_valid_password";
                              }
                              return null;
                            },

                            suffixIcon: IconButton(onPressed: (){
                              obscure =!obscure;
                              setState(() {

                              });
                            }, icon:Icon(obscure? Icons.visibility_off:Icons.visibility,color:AppColors.greyColor) ),obscureText:obscure,obscuringCharacter:"*" ,),
                          SizedBox(height: height*.02,),
                          Text("rePassword",
                              style:AppStyles.med16white),
                          SizedBox(height: height*.02,),
                          CustomTextFormField(hintText:"re_password",hintStyle: AppStyles.med16grey,
                            controller: rePasswordController,
                            borderSideColor:AppColors.greyColor ,
                            validator: (text){
                              if(text ==null || text.trim().isEmpty){
                                return "enter_re_password";
                              }
                              if(text.length<6){
                                return "enter_valid_re_password";
                              }
                              if(rePasswordController.text != passwordController.text){
                                return "pass_should_equal_repass";
                              }
                              return null;
                            },

                            suffixIcon: IconButton(onPressed: (){
                              obscure =!obscure;
                              setState(() {

                              });
                            }, icon:Icon(obscure? Icons.visibility_off:Icons.visibility,color: AppColors.greyColor) ),obscureText:obscure,obscuringCharacter:"*" ,)
                          ,SizedBox(height: height*.04,),
                          CustomElevatedButton(onPressed:(){
                            viewModel.register(name: nameController.text, phone: phoneController.text,
                                rePassword: rePasswordController.text, email: emailController.text, password: passwordController.text);

                          },text:"sign up")

                        ],)),

                ],
              ),
            ),
          ),

        ),
      ),
    );
  }}
