import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:testt/domain/use-ceses/get-all-brands-use-case.dart';
import 'package:testt/domain/use-ceses/get-all-categories-use-case.dart';
import 'package:testt/feature/UI/home/tabs/home-tab/cubit/home-tab-states.dart';

import '../../../../../../core/exception/app-exception.dart';
import '../../../../../../core/utils/app-assets.dart';
@injectable
class HomeTabViewModel extends Cubit<HomeTabStates> {
  GetAllCategoriesUseCase getAllCategoriesUseCase;
  GetAllBrandsUseCase getAllBrandsUseCase;
  HomeTabSuccessState successState =HomeTabSuccessState();

  HomeTabViewModel(
      {required this.getAllBrandsUseCase, required this.getAllCategoriesUseCase})
      :super(HomeTabInitialState());

  List<String> announcements = [
    AppAssets.announcement1,
    AppAssets.announcement2,
    AppAssets.announcement3,
  ];

  void getCategories() async {
    try {
      emit(CategoryLoadingState());
      var categoriesList = await getAllCategoriesUseCase.invoke();
      emit(successState=successState.copyWith(categoriesList: categoriesList));
    } on AppException catch (e) {
      emit(CategoryErrorState(message: e.message));
    }
  }
  void getBrands() async {
    try {
      emit(BrandLoadingState());
      var brandsList = await getAllBrandsUseCase.invoke();
      emit(successState=successState.copyWith(brandsList: brandsList));
    } on AppException catch (e) {
      emit(BrandErrorState(message: e.message));
    }
  }





}

