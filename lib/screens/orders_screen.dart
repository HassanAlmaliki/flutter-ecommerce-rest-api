import 'package:ecommerce/widgets/cart_icon_action.dart';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../data/dummy_data.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  Color _getStatusColor(String status) {
    if (status == 'مكتمل') return AppColors.success;
    if (status == 'قيد الانتظار') return AppColors.secondary;
    if (status == 'ملغي') return AppColors.error;
    return AppColors.textSecondary;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.orders),
        actions: const [
          CartIconAction(),
          SizedBox(width: 8),
        ],
      ),
      body: Center(
        child: Container(
          child: Text('لا توجد طلبات سابقة.'),
        ),
      ),

    );
  }
}