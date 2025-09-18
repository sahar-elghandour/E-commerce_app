import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:testt/feature/UI/home/tabs/home-tab/cubit/home-tab-states.dart';
import 'package:testt/feature/UI/home/tabs/home-tab/cubit/home-tab-view-model.dart';
import '../../../../../config/di/di.dart';
import '../../../../../core/utils/app-colors.dart';
import '../../../../../core/utils/app-styles.dart';
import '../../../widgets/custom-text-form-field.dart';
import '../../../widgets/main-error-widget.dart';
import '../../../widgets/main-loading-widget.dart';
class HomeTab extends StatefulWidget {

  HomeTab({super.key,});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  HomeTabViewModel viewModel = getIt<HomeTabViewModel>();

  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    viewModel.getCategories();
    viewModel.getBrands();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [


              CustomTextFormField(
                controller: searchController,
                hintText: "What do you search for?",
                hintStyle: AppStyles.med14lightBlue,
                fillColor: AppColors.transparentColor,
                prefixIcon: const Icon(Icons.search,
                    size: 35, color: AppColors.primaryColor),
                borderSideColor: AppColors.primaryColor,
              ),
              const SizedBox(height: 16),

              ImageSlideshow(
                indicatorColor: AppColors.primaryColor,
                initialPage: 0,
                indicatorBottomPadding: 15,
                indicatorPadding: 8,
                indicatorRadius: 5,
                indicatorBackgroundColor: AppColors.whiteColor,
                isLoop: true,
                autoPlayInterval: 3000,
                height: 190,
                children: viewModel.announcements.map((url) {
                  return Image.asset(
                    url,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  );
                }).toList(),
              ),

              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Categories", style: AppStyles.bold18primary),
                  Text("View all", style: AppStyles.med14primary),
                ],
              ),
              const SizedBox(height: 12),
               BlocBuilder<HomeTabViewModel,HomeTabStates>(
                 bloc: viewModel,
                 builder: (context, state) {
                   if(state is CategoryErrorState){
                       return MainErrorWidget(errorMessage:state.message
                         ,onTryAgain: (){
                         viewModel.getCategories();
                       },);
                   }else if(state is HomeTabSuccessState) {
                     return GridView.builder(
                       itemCount: state.categoriesList?.length ?? 0,
                       shrinkWrap: true,
                       physics: const NeverScrollableScrollPhysics(),
                       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                         crossAxisCount: 4,
                         mainAxisExtent: 120,
                         crossAxisSpacing: 12,
                         mainAxisSpacing: 12,
                       ),
                       itemBuilder: (context, index) {
                         final category = state.categoriesList![index];
                         return Column(
                           children: [
                             CircleAvatar(
                               radius: 40,
                               backgroundColor: AppColors.greyColor.withOpacity(0.2),
                               child: ClipOval(
                                 child: CachedNetworkImage(
                                   imageUrl: category.image ?? '',
                                   fit: BoxFit.cover,
                                   width: 80,
                                   height: 80,
                                   placeholder: (context, url) =>
                                   const Center(child: CircularProgressIndicator()),
                                   errorWidget: (context, url, error) =>
                                   const Icon(Icons.error, color: AppColors.primaryColor),
                                 ),
                               ),
                             ),

                             const SizedBox(height: 8),
                             Expanded(
                               child: Text(
                                 category.name ?? '',
                                 textAlign: TextAlign.center,
                                 style: AppStyles.med12primary,


                               ),
                             ),
                           ],
                         );
                       },
                     );
                   }else {
                     //todo: loading
                     return const MainLoadingWidget();
                   }

                 },
               ),

              const SizedBox(height: 20),
              Text("Home Appliance", style: AppStyles.bold22primary),
              const SizedBox(height: 30),


              BlocBuilder<HomeTabViewModel,HomeTabStates>(
                bloc: viewModel,
                builder: (context, state) {

                  if(state is BrandErrorState){
                    return MainErrorWidget(errorMessage:state.message
                      ,onTryAgain: (){
                        viewModel.getBrands();
                      },);
                  }else if(state is HomeTabSuccessState) {

                    return GridView.builder(
                      itemCount: state.brandsList?.length ?? 0,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        mainAxisExtent: 120,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemBuilder: (context, index) {
                        final item = state.brandsList![index];

                        return Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: CachedNetworkImage(
                                imageUrl: item.image ?? '',
                                height: 80,
                                width: 80,
                                fit: BoxFit.fill,
                                placeholder: (context, url) =>
                                const Center(child: CircularProgressIndicator()),
                                errorWidget: (context, url, error) =>
                                const Icon(Icons.error, color: AppColors.primaryColor),
                              ),
                            ),

                            const SizedBox(height: 6),
                            Text(
                              item.name ?? '',
                              textAlign: TextAlign.center,
                              style: AppStyles.med12primary,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        );
                      },
                    );

                  }else {
                    //todo: loading
                    return const MainLoadingWidget();
                  }

                },


              ),






















            ],
          ),
        ),
      ),
    );
  }
}



