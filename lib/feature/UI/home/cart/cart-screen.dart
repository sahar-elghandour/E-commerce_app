import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testt/core/utils/app-assets.dart';
import 'package:testt/core/utils/toast-utils.dart';
import 'package:testt/feature/UI/home/cart/cart-item.dart';
import 'package:testt/feature/UI/home/cart/cubit/cart-states.dart';
import 'package:testt/feature/UI/home/cart/cubit/cart-view-model.dart';
import 'package:testt/feature/UI/widgets/main-loading-widget.dart';
import '../../../../core/utils/app-colors.dart';
import '../../../../core/utils/app-routes.dart';
import '../../../../core/utils/app-styles.dart';
import '../../widgets/custom-elevated-button.dart';
import '../../widgets/main-error-widget.dart';
import 'cart-list.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {


 @override
  void initState() {
   // TODO: implement initState
   super.initState();
   CartViewModel.get(context).getItemsCart();
 }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cart", style: AppStyles.bold18primary),
        centerTitle: true,
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        actions: [
          Stack(children: [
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

        ]),
      body: BlocListener<CartViewModel,CartStates>(

        listener: ( context, state) {
         if(state is GetCartSuccessState) {
           ToastUtils.toastMsg(msg: state.message??'success', color: AppColors.primaryColor, textColor:AppColors.whiteColor);
         }
        },
        child: BlocBuilder<CartViewModel,CartStates>(

          builder: ( context,  state) {
            if(state is GetCartErrorState) {

              return MainErrorWidget(errorMessage: state.message);

            }else if (state is GetCartSuccessState) {
              final cart = state.getCart;

              return Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: cart.products?.length ?? 0,
                      itemBuilder: (context, index) {
                        final item = cart.products![index];

                        return CartItem(
                          image: item.product?.imageCover ?? "",
                          title: item.product?.title ?? "",
                          price: item.price ?? 0,
                          quantity: item.count ?? 1,
                          onIncrease: () {
                            // TODO: call viewModel to increase count
                            int count = item.count!;
                            count++;
                            setState(() {

                            });
                            CartViewModel.get(context).updateCart(item.product?.id??'', count);

                          },
                          onDecrease: () {
                            // TODO: call viewModel to decrease count
                            int count = item.count!;
                            if(count>1){
                              count--;
                              setState(() {

                              });
                            }
                            CartViewModel.get(context).updateCart(item.product?.id??'', count);
                          },
                          onRemove: () {
                            // TODO: call viewModel to remove item
                            final productId = item.product?.id ?? '';
                            if (productId.isNotEmpty) {
                              CartViewModel.get(context).deleteCart(productId);
                            }
                          },
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 40),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Total price", style: AppStyles.med14LightBlue),
                            Text("EGP ${cart.totalCartPrice}", style: AppStyles.bold18primary),
                          ],
                        ),
                        SizedBox(
                          width: 180,
                          child: CustomElevatedButton(
                            text: "Check Out",
                            textStyle: AppStyles.bold16white,
                            backgroundColorButton: AppColors.primaryColor,
                            onPressed: () {},
                            suffixIconName: Icons.arrow_forward,
                            suffixIconColor: AppColors.whiteColor,
                          ),
                        )
                      ],
                    ),
                  )
                ],
              );
            }
            else{
              return MainLoadingWidget();

            }

          },

        ),
      ),
    );
  }
}
