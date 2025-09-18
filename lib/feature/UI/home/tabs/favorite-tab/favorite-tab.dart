import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../core/utils/app-assets.dart';
import '../../../../../core/utils/app-colors.dart';
import '../../../../../core/utils/app-routes.dart';
import '../../../../../core/utils/app-styles.dart';
import '../../../widgets/custom-elevated-button.dart';
import '../../../widgets/custom-text-form-field.dart';
import '../../cart/cubit/cart-states.dart';
import '../../cart/cubit/cart-view-model.dart';

class FavoriteTab extends StatelessWidget {
  const FavoriteTab({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Padding(
        padding: EdgeInsets.all(width * 0.03),
        child: SafeArea(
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
                child: ListView.separated(
                  itemCount: 3,
                  separatorBuilder: (context, index) {
                    return SizedBox(height: height*.015,);
                  },
                  itemBuilder: (context, index) {
                    return _buildFavoriteItem(context);
                  },
                ),
              ),


            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFavoriteItem(BuildContext context,) {
    var width = MediaQuery.of(context).size.width;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.light2BlueColor, width: 1),
        color: AppColors.whiteColor,
      ),
      padding: EdgeInsets.all(width * 0.02),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              AppAssets.product,
              width: width * 0.22,
              height: width * 0.22,
              fit: BoxFit.cover,
            ),
          ),

          SizedBox(width: width * 0.04),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        "Nike Air Jordon",
                        style: AppStyles.bold14black,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(
                      Icons.favorite_border,
                      color: AppColors.primaryColor,
                    ),
                  ],
                ),

                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.circle, size: 12, color: AppColors.primaryColor),
                    SizedBox(width: 4),
                    Text(
                      "Black color",
                      style: AppStyles.med14primary,
                    ),
                  ],
                ),

                SizedBox(height: 8),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text("EGP 1,200", style: AppStyles.bold16primary),
                        SizedBox(width: 6),
                        Text(
                          "EGP 1,500",
                          style: AppStyles.med14LightBlue.copyWith(
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ),Expanded(
                          child: CustomElevatedButton(
                        text: "Add to Cart",
                        textStyle: AppStyles.bold14black.copyWith(
                          color: AppColors.whiteColor,
                        ),
                        backgroundColorButton: AppColors.primaryColor,
                        onPressed: () {

                        },
                      )),

                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


