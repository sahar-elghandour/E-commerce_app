import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testt/config/di/di.dart';
import 'package:testt/config/my-block-observer.dart';
import 'package:testt/core/utils/cache/shared-prefs-utils.dart';
import 'package:testt/feature/UI/auth/register/register-screen.dart';
import 'package:testt/feature/UI/home/cart/cart-screen.dart';
import 'package:testt/feature/UI/home/cart/cubit/cart-view-model.dart';
import 'package:testt/feature/UI/home/home-screen/home-screen.dart';




import 'core/utils/app-routes.dart';
import 'feature/UI/auth/login/login-screen.dart';
import 'feature/UI/home/product-details-screen/product-details.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer=MyBlocObserver();
  configureDependencies();
  await SharedPrefsUtils.init();
  String routeName;
  var token =SharedPrefsUtils.getData(key:'token');
  if(token== null){
    //todo:no user no token => login screen
    routeName=AppRoutes.loginRouteName;
  }else{
    //todo: user =>  token => home screen
    routeName=AppRoutes.homeRouteName;
  }
  runApp(
      MultiBlocProvider(

          providers: [
            BlocProvider(create: (context) =>getIt<CartViewModel>())
          ],
          child: MyApp(routeName: routeName,)));
}
class MyApp extends StatelessWidget{
  String routeName;
  MyApp({required this.routeName});
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: routeName,
      routes: {
        AppRoutes.loginRouteName:(context)=>LoginScreen(),
        AppRoutes.registerRouteName:(context)=>RegisterScreen(),
        AppRoutes.homeRouteName:(context)=>HomeScreen(),
        AppRoutes.productDetailsRouteName:(context)=>ProductDetailsScreen(),
        AppRoutes.cartRouteName:(context)=>CartScreen(),


      },


    );
  }

}