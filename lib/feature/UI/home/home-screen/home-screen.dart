import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testt/config/di/di.dart';
import 'package:testt/feature/UI/home/cart/cubit/cart-view-model.dart';
import 'package:testt/feature/UI/home/home-screen/cubit/home-screen-states.dart';
import 'package:testt/feature/UI/home/home-screen/cubit/home-screen-view-model.dart';
import 'package:testt/feature/UI/home/tabs/products-tab/products-tab.dart';
import 'package:testt/feature/UI/home/tabs/favorite-tab/favorite-tab.dart';
import 'package:testt/feature/UI/home/tabs/profile-tab/profile-tab.dart';

import '../../../../core/utils/app-assets.dart';
import '../../../../core/utils/app-colors.dart';
import '../../../../core/utils/app-routes.dart';
import '../../../../core/utils/app-styles.dart';
import '../cart/cubit/cart-states.dart';
import '../tabs/home-tab/home-tab.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen();

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeScreenViewModel viewModel = getIt<HomeScreenViewModel>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    CartViewModel.get(context).getItemsCart();
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return BlocBuilder<HomeScreenViewModel,HomeScreenStates>(
      bloc: viewModel,
      builder: ( context,state) {
        return   Scaffold(
            bottomNavigationBar: Container(
              margin: EdgeInsets.symmetric(
                horizontal: width * .02,
                vertical: height * .017,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: AppColors.primaryColor,
              ),
              height: height * .066,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  buildNavIcon(
                      selectedIconName: AppAssets.selectedHomeIcon,
                      unSelectedIconName: AppAssets.homeIcon,
                      index: 0),
                  buildNavIcon(
                      selectedIconName: AppAssets.selectedCategoryIcon,
                      unSelectedIconName: AppAssets.categoryIcon,
                      index: 1),
                  buildNavIcon(
                      selectedIconName: AppAssets.selectedFavIcon,
                      unSelectedIconName: AppAssets.favIcon,
                      index: 2),
                  buildNavIcon(
                      selectedIconName: AppAssets.selectedProfileIcon,
                      unSelectedIconName: AppAssets.profileIcon,
                      index: 3),
                ],
              ),
            ),
            body: SafeArea(
              child: Column(
                children: [
                  if(viewModel.selectedIndex !=3)
                    Row(
                      children: [
                        Image.asset(AppAssets.routeIcon, height: 32),
                        Spacer(),
                        GestureDetector(
                          onTap: (){
                            Navigator.pushNamed(context,AppRoutes.cartRouteName);
                          },
                          child: Stack(children: [
                            CircleAvatar(
                                radius: 12,
                                backgroundColor: AppColors.primaryColor,
                                child: BlocBuilder<CartViewModel,CartStates>(
                                  builder: ( context, state) {
                                    final viewModel = CartViewModel.get(context);
                                    return Text(viewModel.numOfCartItems.toString(),style: AppStyles.med16white,);

                                  },
                                )),
                            Image.asset(AppAssets.cartIcon, height: 45,width: 70,),
                          ],),
                        )


                      ],
                    ),

                  Expanded(child: viewModel.taps[viewModel.selectedIndex]),
                ],
              ),
            ));

      },

    );
  }

  Widget buildNavIcon({
    required String selectedIconName,
    required String unSelectedIconName,
    required int index,
  }) {
    bool isSelected = viewModel.selectedIndex == index;

    return GestureDetector(
      onTap:(){
        viewModel.changeSelectedIndex(index);
      },
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? AppColors.whiteColor : Colors.transparent,
        ),
        child: ImageIcon(
          AssetImage(isSelected ? selectedIconName : unSelectedIconName),
          size: 24,
          color: isSelected ? AppColors.primaryColor : AppColors.whiteColor,
        ),
      ),
    );
  }

}