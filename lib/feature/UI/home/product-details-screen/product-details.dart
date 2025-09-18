import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:readmore/readmore.dart';
import 'package:testt/domain/entities/response/product.dart';

import '../../../../core/utils/app-assets.dart';
import '../../../../core/utils/app-colors.dart';
import '../../../../core/utils/app-styles.dart';
import '../../../../core/utils/toast-utils.dart';
import '../../widgets/custom-elevated-button.dart';
import '../cart/cubit/cart-view-model.dart';


class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int quantity = 1;
  int selectedSize = 40;
  int selectedColor = 1;

  final List<int> sizes = [38, 39, 40, 41, 42];
  final List<Color> colors = [
    Colors.brown,
    Colors.red,
    Colors.black,
    Colors.green,
    Colors.blue,
  ];

  @override
  Widget build(BuildContext context) {
    var product = ModalRoute.of(context)!.settings.arguments as Product;
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primaryColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Product Details",
            style: TextStyle(color: AppColors.primaryColor)),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: AppColors.primaryColor),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.shopping_cart_outlined,
                color: AppColors.primaryColor),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Stack(
              children: [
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
                  children: product.images!.map((url) {
                    return CachedNetworkImage(
                      imageUrl: url,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      placeholder: (context, url) => Center(
                        child: CircularProgressIndicator(color: AppColors.primaryColor),
                      ),
                      errorWidget: (context, url, error) => Icon(Icons.error, color: Colors.red),
                    );
                  }).toList(),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(6),
                    child: const Icon(Icons.favorite_border,
                        color: AppColors.primaryColor),
                  ),
                )
              ],
            ),
            const SizedBox(height: 16),


            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text("${product.title}",
                      style: AppStyles.bold18primary),
                ),
                Text("EGP ${product.price}",
                    style: AppStyles.bold18primary),
              ],
            ),
            const SizedBox(height: 8),


            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    border: Border.all(color: AppColors.lightBlueColor),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child:  Text(
                    "${product.sold} Sold",
                    style: TextStyle(fontSize: 12, color: AppColors.primaryColor),
                  ),
                ),
                const SizedBox(width: 12),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 18),
                    const SizedBox(width: 4),
                    Text("${product.ratingsAverage} (${product.ratingsQuantity})", style: const TextStyle(fontSize: 12)),
                  ],
                ),
                const Spacer(),

                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    border: Border.all(color: AppColors.primaryColor),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (quantity > 1) {
                            setState(() {
                              quantity--;
                            });
                          }
                        },
                        child: Container(
                          width: 22,
                          height: 28,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primaryColor,
                            border: Border.all(color: AppColors.whiteColor, width: 2),
                          ),
                          child: const Icon(Icons.remove, size: 16, color: Colors.white),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          quantity.toString(),
                          style: AppStyles.med16white,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            quantity++;
                          });
                        },
                        child: Container(
                          width: 22,
                          height: 28,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primaryColor,
                            border: Border.all(color: AppColors.whiteColor, width: 2),
                          ),
                          child: const Icon(Icons.add, size: 16, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),

              ],
            ),
            const SizedBox(height: 16),

            Text("Description", style: AppStyles.bold15primary),
            const SizedBox(height: 16),

            ReadMoreText(
              product.description??'',
              style: AppStyles.med14lightBlue,
              trimExpandedText:
              'Read Less',
              trimCollapsedText:
              ' Read More',
              trimLines: 2,
              trimMode: TrimMode.Line,
              colorClickableText: AppColors.primaryColor,


            ),
            const SizedBox(height: 6),



            Text("Size", style: AppStyles.bold15primary),
             SizedBox(height: 6),
            Row(
              children: sizes
                  .map(
                    (size) => GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedSize = size;
                    });
                  },
                  child: Container(
                    margin:  EdgeInsets.only(right: 10),
                    padding:  EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: selectedSize == size
                          ? AppColors.primaryColor
                          : Colors.transparent,
                    ),
                    child: Text(
                      size.toString(),
                      style: TextStyle(
                        color: selectedSize == size
                            ? Colors.white
                            : AppColors.primaryColor,
                      ),
                    ),
                  ),
                ),
              )
                  .toList(),
            ),
            const SizedBox(height: 16),


            Text("Color", style: AppStyles.bold15primary),
            const SizedBox(height: 6),
            Row(
              children: List.generate(colors.length, (index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedColor = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 10),
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: colors[index],
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: selectedColor == index
                            ? AppColors.primaryColor
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Total price", style: AppStyles.med14lightBlue),
                      const SizedBox(height: 4),
                      Text('${product.price! * quantity}', style: AppStyles.bold18primary),
                    ],
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: CustomElevatedButton(
                    text: "Add to cart",
                    textStyle:AppStyles.med16white,
                    onPressed: () {
                      CartViewModel.get(context).addToCart(product.id ?? '',count: quantity);
                      ToastUtils.toastMsg(msg: "Added to cart successfully", color:AppColors.primaryColor, textColor:AppColors.whiteColor);
                    },
                    icon: true,
                    iconName: AppAssets.cart2,
                    backgroundColorButton: AppColors.primaryColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
