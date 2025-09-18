import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testt/config/di/di.dart';
import 'package:testt/core/utils/cache/shared-prefs-utils.dart';
import 'package:testt/feature/UI/auth/login/cubit/login-view-model.dart';
import 'package:testt/feature/UI/auth/states/auth-states.dart';


import '../../../../core/utils/app-assets.dart';
import '../../../../core/utils/app-colors.dart';
import '../../../../core/utils/app-routes.dart';
import '../../../../core/utils/app-styles.dart';
import '../../../../core/utils/dialog-utils.dart';
import '../../widgets/custom-elevated-button.dart';
import '../../widgets/custom-text-form-field.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {


  TextEditingController emailController =TextEditingController(text:"saharsamir123@gmail.com" );

  TextEditingController passwordController =TextEditingController(text: "sahar@123");

  bool obscure=true;
  LoginViewModel viewModel= getIt<LoginViewModel>();

  @override
  Widget build(BuildContext context) {
    var width =   MediaQuery.of(context).size.width;
    var height =   MediaQuery.of(context).size.height;

    return BlocListener<LoginViewModel,AuthStates>(
      bloc: viewModel,
      listener: (BuildContext context, AuthStates state) {
        if(state is AuthLoadingState) {

          DialogUtils.showLopading(context: context,textLoading: "Waiting...");

        }else if(state is AuthErrorState) {

          DialogUtils.hideLoading( context: context);

          DialogUtils.showMsg(context: context, msg: state.message, title: 'Error', posActionName: 'Ok');

        }else if(state is AuthSuccessState) {

          DialogUtils.hideLoading(context: context);

          DialogUtils.showMsg(context: context, msg: 'Login Successfully',
              title: 'Success', posActionName: 'Ok',posAction: (){
            //todo:save token
                SharedPrefsUtils.saveData(key:'token', value: state.authResponse.token??'');
                //todo:Navigate to home
                Navigator.pushReplacementNamed(context, AppRoutes.homeRouteName);
          });

        }
      },
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(AppAssets.loginBg),fit: BoxFit.fill)
        ),
        child: Scaffold(
          backgroundColor: AppColors.transparentColor,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: width*.04),
              child: SingleChildScrollView(
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [

                    SizedBox(height: height*.3,),
                    Form( key:viewModel.formkey,
                        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text("User Name"
                                ,style: AppStyles.med16white),
                            SizedBox(height: height*.02,),
                            CustomTextFormField(hintText: "email"
                            ,controller: emailController,hintStyle:AppStyles.med16grey,
                              kerboardType: TextInputType.emailAddress,borderSideColor:AppColors.greyColor,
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
                            Text("Password"
                                ,style: AppStyles.med16white),
                            SizedBox(height: height*.02,),
                            CustomTextFormField(hintText:"password",hintStyle: AppStyles.med16grey,
                              controller: passwordController,
                              kerboardType:TextInputType.visiblePassword ,
                              borderSideColor: AppColors.greyColor,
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
                              }, icon:Icon(obscure? Icons.visibility_off:Icons.visibility,color:AppColors.greyColor) ),obscureText:obscure,obscuringCharacter:"*" ,)
                            ,Row(mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton(onPressed: (){}, child:Text("Forget Password?"
                                  ,style: AppStyles.bold16white))
                              ],),
                            SizedBox(height: height*.02,),
                            CustomElevatedButton(onPressed:(){
                              viewModel.login(email: emailController.text,
                                  password: passwordController.text);

                            },text: "login",)
                            , SizedBox(height: height*.02,),
                            Row(mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("Don't have an account?",
                                      style:AppStyles.med16white)
                                  ,TextButton(onPressed: (){
                                    Navigator.pushReplacementNamed(context, AppRoutes.registerRouteName);

                                  }, child: Text("Create Account",style: AppStyles.bold16white))
                                ])
                            , SizedBox(height: height*.01,)
                            ,
                            SizedBox(height: height*.02,),


                          ],)),

                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }}

