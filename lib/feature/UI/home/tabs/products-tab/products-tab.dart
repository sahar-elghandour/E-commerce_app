import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testt/config/di/di.dart';
import 'package:testt/core/utils/toast-utils.dart';
import 'package:testt/feature/UI/home/cart/cubit/cart-view-model.dart';
import 'package:testt/feature/UI/home/tabs/products-tab/cubit/product-tab-states.dart';
import 'package:testt/feature/UI/home/tabs/products-tab/cubit/product-tab-view-model.dart';

import '../../../../../core/utils/app-assets.dart';
import '../../../../../core/utils/app-colors.dart';
import '../../../../../core/utils/app-routes.dart';
import '../../../../../core/utils/app-styles.dart';
import '../../../widgets/custom-text-form-field.dart';
import '../../../widgets/main-error-widget.dart';
import '../../../widgets/main-loading-widget.dart';
import '../../cart/cubit/cart-states.dart';
class ProductsTab extends StatefulWidget {
  ProductsTab({super.key});

  @override
  State<ProductsTab> createState() => _ProductsTabState();
}

class _ProductsTabState extends State<ProductsTab> {
  ProductTabViewModel viewModel = getIt<ProductTabViewModel>();

  @override
  void initState() {
    super.initState();
    viewModel.getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              CustomTextFormField(
                controller: TextEditingController(),
                hintText: "What do you search for?",
                prefixIcon: const Icon(Icons.search,
                    size: 30, color: AppColors.primaryColor),
                borderSideColor: AppColors.primaryColor,
                fillColor: AppColors.transparentColor,
                hintStyle: AppStyles.med14lightBlue,
              ),
              const SizedBox(height: 16),

              Expanded(
                child: BlocBuilder<ProductTabViewModel, ProductTabStates>(
                  bloc: viewModel,
                  builder: (context, state) {
                    if (state is ProductErrorState) {
                      return MainErrorWidget(
                        errorMessage: state.message,
                        onTryAgain: () {
                          viewModel.getProducts();
                        },
                      );
                    } else if (state is ProductSuccessState) {
                      return GridView.builder(
                        itemCount: state.productList?.length ?? 0,
                        gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 0.65,
                        ),
                        itemBuilder: (context, index) {
                          final product = state.productList![index];
                          return GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                  context, AppRoutes.productDetailsRouteName,arguments: state.productList![index]);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColors.whiteColor,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: AppColors.light2BlueColor,
                                  width: 1.2,
                                ),
                              ),
                              child: Column(
                                children: [

                                  Expanded(
                                    flex: 1,
                                    child: Stack(
                                      children: [
                                        ClipRRect(
                                          borderRadius:
                                          BorderRadius.circular(10),
                                          child: CachedNetworkImage(
                                            height: double.infinity,
                                            width: double.infinity,
                                            fit: BoxFit.fill,
                                            imageUrl: product.imageCover ?? '',
                                            placeholder: (context, url) =>
                                                Center(
                                                    child:
                                                    CircularProgressIndicator(
                                                      color: AppColors.greyColor,
                                                    )),
                                            errorWidget: (context, url, error) =>
                                            const Icon(Icons.error),
                                          ),
                                        ),
                                        Positioned(
                                          top: 8,
                                          right: 8,
                                          child: Container(
                                            padding: const EdgeInsets.all(4),
                                            decoration: const BoxDecoration(
                                              color: Colors.white,
                                              shape: BoxShape.circle,
                                            ),
                                            child:  Icon(
                                              Icons.favorite_border,
                                              size: 18,
                                              color: AppColors.primaryColor,
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8),
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                        children: [
                                          Text(
                                            product.title ?? '',
                                            style: AppStyles.med14primary,
                                            maxLines: 3,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          Row(
                                            children: [
                                              Text("EGP ${product.price}",
                                                  style:
                                                  AppStyles.bold15primary),
                                              const SizedBox(width: 6),
                                              Text(
                                                "EGP ${product.price! * 2}",
                                                style: AppStyles.med12primary
                                                    .copyWith(
                                                  decoration: TextDecoration
                                                      .lineThrough,
                                                  color: AppColors
                                                      .light2BlueColor,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Text(
                                                    "Review (${product.ratingsAverage})",
                                                    style: const TextStyle(
                                                        fontSize: 12),
                                                  ),
                                                  const SizedBox(width: 2),
                                                  const Icon(Icons.star,
                                                      size: 14,
                                                      color: Colors.amber),
                                                ],
                                              ),
                                              Container(
                                                height: 28,
                                                width: 28,
                                                decoration: const BoxDecoration(
                                                  color: AppColors.primaryColor,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: IconButton(
                                                  padding: EdgeInsets.zero,
                                                  constraints: const BoxConstraints(),
                                                  onPressed: () {
                                                    CartViewModel.get(context).addToCart(product.id ?? '',count: 1);
                                                    ToastUtils.toastMsg(msg: "Added to cart successfully", color:AppColors.primaryColor, textColor:AppColors.whiteColor);
                                                  },
                                                  icon: const Icon(Icons.add, size: 18, color: AppColors.whiteColor),
                                                ),
                                              )

                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    } else {
                      return const MainLoadingWidget();
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


