import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/app-colors.dart';
import '../../../../core/utils/app-styles.dart';


class CartItem extends StatelessWidget {
  final String image;
  final String title;
  final int price;
  final int quantity;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onRemove;

  const CartItem({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                height: 80,
                width: 80,
                fit: BoxFit.fill,
                imageUrl:image ,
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
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppStyles.bold16primary),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 5,
                        backgroundColor: AppColors.redColor,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        "color | Size: 40",
                        style: AppStyles.med14primary,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text("EGP $price", style: AppStyles.med16black),
                ],
              ),
            ),
            Column(
              children: [
                IconButton(
                  onPressed: onRemove,
                  icon: const Icon(Icons.delete, color: AppColors.primaryColor),
                )
                ,Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    border: Border.all(color: AppColors.primaryColor),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [

                      GestureDetector(
                        onTap: onDecrease,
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
                        onTap: onIncrease,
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
            )
          ],
        ),
      ),
    );
  }
}
