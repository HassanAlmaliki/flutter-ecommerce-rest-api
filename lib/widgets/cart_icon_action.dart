import 'package:ecommerce/constants/app_colors.dart';
import 'package:ecommerce/cart/data/cart_manager.dart';
import 'package:ecommerce/cart/cart_screen.dart';
import 'package:flutter/material.dart';

class CartIconAction extends StatelessWidget {
  final Color iconColor;

  const CartIconAction({
    super.key,
    this.iconColor = AppColors.textPrimary, // القيمة الافتراضية هي لون النص الأساسي
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: cartManager,
      builder: (context, child) {
        final totalQuantity = cartManager.totalQuantity;
        return Stack(
          children: [
            IconButton(

              icon: Icon(
                Icons.shopping_cart_outlined,
                size: 28,
                color: iconColor,
              ),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const CartScreen()),
                );
              },
            ),
            if (totalQuantity > 0)
              Positioned(
                right: 5,
                top: 5,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: AppColors.secondary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 18,
                    minHeight: 18,
                  ),
                  child: Text(
                    totalQuantity.toString(),
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              )
          ],
        );
      },
    );
  }
}