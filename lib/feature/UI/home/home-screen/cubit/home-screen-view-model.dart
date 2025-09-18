import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:testt/feature/UI/home/home-screen/cubit/home-screen-states.dart';

import '../../tabs/favorite-tab/favorite-tab.dart';
import '../../tabs/home-tab/home-tab.dart';
import '../../tabs/products-tab/products-tab.dart';
import '../../tabs/profile-tab/profile-tab.dart';
@injectable
class HomeScreenViewModel extends Cubit<HomeScreenStates>{
  HomeScreenViewModel():super(HomeInitialState());

  List<Widget> taps = [HomeTab(),ProductsTab(), FavoriteTab(), ProfileTab()];
  int selectedIndex = 0;
  void changeSelectedIndex(int index){
      selectedIndex = index;
      emit(ChangeSelectedIndexState());

  }

}