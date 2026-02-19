import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../models/cart_item.dart';
import 'data/cart_manager.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final double _shippingCost = 30.0;

  // 1. حساب الإجمالي يعتمد الآن على CartManager
  double get _subtotal {
    return cartManager.subtotal;
  }

  double get _total => _subtotal + _shippingCost;


  void _updateQuantity(CartItem item, int delta) {
    cartManager.updateQuantity(item, delta);

  }

  @override
  void initState() {
    super.initState();

    cartManager.addListener(_onCartChanged);
  }

  void _onCartChanged() {

    setState(() {});
  }

  @override
  void dispose() {

    cartManager.removeListener(_onCartChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final cartItems = cartManager.items;

    return Scaffold(
      appBar: AppBar(
        title: const Text('السلة'),
      ),
      body: Column(
        children: [
          // قائمة المنتجات
          Expanded(
            child: cartItems.isEmpty
                ? const Center(child: Text('السلة فارغة حالياً.'))
                : ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                return _CartItemTile(
                  item: cartItems[index],
                  onQuantityChanged: _updateQuantity,
                );
              },
            ),
          ),

          // ملخص السلة وزر إتمام الشراء
          if (cartItems.isNotEmpty) _buildSummaryAndCheckout(context),
        ],
      ),
    );
  }


  Widget _buildSummaryAndCheckout(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.background,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: 5,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildSummaryRow('المجموع الفرعي:', _subtotal),
          const SizedBox(height: 8),
          _buildSummaryRow('الشحن:', _shippingCost, isBold: false),
          const Divider(),
          _buildSummaryRow('الإجمالي:', _total, isTotal: true),
          const SizedBox(height: 16),

          // زر إتمام الشراء
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const CheckoutScreen()),
              );
            },
            child: const Text('إتمام الشراء',style: TextStyle(fontFamily: 'Tajawal'),),
          ),
        ],
      ),
    );
  }


  Widget _buildSummaryRow(String title, double amount, {bool isBold = true, bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: isBold ? FontWeight.bold : FontWeight.w400,
            fontSize: isTotal ? 18 : 16,
          ),
        ),
        Text(
          '${amount.toStringAsFixed(2)} ر.س',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w400,
            color: isTotal ? AppColors.primary : AppColors.textPrimary,
            fontSize: isTotal ? 18 : 16,
          ),
        ),
      ],
    );
  }
}


class _CartItemTile extends StatelessWidget {

  final CartItem item;
  final Function(CartItem, int) onQuantityChanged;
  const _CartItemTile({required this.item, required this.onQuantityChanged});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [

            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.image, color: AppColors.textSecondary, size: 30),
            ),
            const SizedBox(width: 12),

            // الاسم والسعر
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.product.name,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  // السعر يتم حسابه مباشرة من CartItem
                  Text(
                    '${item.subtotal.toStringAsFixed(2)} ر.س',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.primary),
                  ),
                ],
              ),
            ),


            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.cardBackground),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.add, size: 20),
                    onPressed: () => onQuantityChanged(item, 1),
                  ),
                  Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.bold)),
                  IconButton(
                    icon: const Icon(Icons.remove, size: 20),
                    onPressed: () => onQuantityChanged(item, -1),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}