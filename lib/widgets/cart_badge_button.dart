import 'package:flutter/material.dart';

import '../services/cart_state.dart';
import '../theme/app_theme.dart';

class CartBadgeButton extends StatelessWidget {
  final VoidCallback onPressed;

  const CartBadgeButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final cart = CartScope.of(context);
    final count = cart.itemCount;

    return IconButton(
      onPressed: onPressed,
      tooltip: 'Sepet',
      icon: Badge(
        isLabelVisible: count > 0,
        label: Text('$count'),
        backgroundColor: AppTheme.accent,
        child: const Icon(Icons.shopping_bag_outlined),
      ),
    );
  }
}
