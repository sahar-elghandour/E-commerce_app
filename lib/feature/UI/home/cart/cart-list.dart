import 'package:flutter/material.dart';
import 'cart-item.dart';


class CartList extends StatelessWidget {
  final List<Map<String, dynamic>> items;
  final void Function(int) onIncrease;
  final void Function(int) onDecrease;
  final void Function(int) onRemove;

  const CartList({
    super.key,
    required this.items,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return CartItem(
          image: item['image'],
          title: item['title'],
          price: item['price'],
          quantity: item['quantity'],
          onIncrease: () => onIncrease(index),
          onDecrease: () => onDecrease(index),
          onRemove: () => onRemove(index),
        );
      },
    );
  }
}
