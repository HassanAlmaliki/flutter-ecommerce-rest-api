import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../screens/orders_screen.dart';
import 'data/cart_manager.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey();
  String? _selectedPaymentMethod = 'كاش عند الاستلام';
  final List<String> _paymentMethods = [
    'كاش عند الاستلام',
    'بطاقة مدى',
    'Apple Pay',
  ];

  final double _shippingCost = 30.0;

  // 2. حساب الإجمالي الديناميكي من CartManager
  double get _subtotal => cartManager.subtotal;
  double get _total => _subtotal + _shippingCost;


  void _confirmOrder() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // 3. إفراغ السلة قبل التوجيه
    cartManager.clearCart();


    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('تم تأكيد طلبك بنجاح!'),
        backgroundColor: AppColors.success,
        duration: Duration(seconds: 2),
      ),
    );

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const OrdersScreen()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إتمام الشراء'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[

              Text('بيانات العنوان', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),

              TextFormField(
                textAlign: TextAlign.right,
                decoration: const InputDecoration(labelText: 'المدينة'),
                validator: (value) => value!.isEmpty ? 'الرجاء إدخال المدينة.' : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                textAlign: TextAlign.right,
                decoration: const InputDecoration(labelText: 'الشارع ورقم المبنى'),
                validator: (value) => value!.isEmpty ? 'الرجاء إدخال الشارع.' : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                textAlign: TextAlign.right,
                decoration: const InputDecoration(labelText: 'ملاحظات إضافية (اختياري)'),
                maxLines: 3,
              ),

              const SizedBox(height: 30),

              Text('اختيار وسيلة الدفع', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),

              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.cardBackground),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: _paymentMethods.map((method) {
                    return RadioListTile<String>(
                      title: Text(method, style: const TextStyle(fontWeight: FontWeight.w500)),
                      value: method,
                      groupValue: _selectedPaymentMethod,
                      activeColor: AppColors.primary,
                      onChanged: (value) {
                        setState(() {
                          _selectedPaymentMethod = value;
                        });
                      },
                      controlAffinity: ListTileControlAffinity.trailing,
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 40),

              _buildSummarySection(context),

              const SizedBox(height: 20),

              // زر تأكيد الطلب
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _confirmOrder,
                  child: const Text('تأكيد الطلب والدفع',style: TextStyle(fontFamily: 'Tajawal'),),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildSummarySection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('ملخص الطلب', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          _buildSummaryRow('المجموع الفرعي للمنتجات:', _subtotal, context),
          _buildSummaryRow('تكلفة الشحن:', _shippingCost, context),
          const Divider(),
          _buildSummaryRow('الإجمالي النهائي:', _total, context, isTotal: true),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String title, double amount, BuildContext context, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
            ),
          ),
          Text(
            '${amount.toStringAsFixed(2)} ر.س',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: isTotal ? AppColors.primary : AppColors.textPrimary,
              fontSize: isTotal ? 17 : 16,
            ),
          ),
        ],
      ),
    );
  }
}