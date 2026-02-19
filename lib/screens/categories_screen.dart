

import 'package:ecommerce/cart/data/cart_manager.dart';
import 'package:ecommerce/widgets/cart_icon_action.dart';
import 'package:ecommerce/screens/product_details_screen.dart';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../data/dummy_data.dart';
import '../models/product.dart';
import '../models/category.dart';

class CategoriesScreen extends StatefulWidget {
  final String? initialCategoryName;
  const CategoriesScreen({super.key, this.initialCategoryName});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  late int _initialTabIndex;
  bool _isGridView = true;

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await loadDataFromApi(); // تحميل البيانات من API
    _setInitialTabIndex();
    setState(() {
      _isLoading = false;
    });
  }

  void _setInitialTabIndex() {
    final initialIndex = categories.indexWhere((c) => c.name == widget.initialCategoryName);
    _initialTabIndex = initialIndex != -1 ? initialIndex : 0;
  }

  void _toggleView() {
    setState(() {
      _isGridView = !_isGridView;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return DefaultTabController(
      length: categories.length,
      initialIndex: _initialTabIndex,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'المنتجات',
            style: TextStyle(color: AppColors.background, fontWeight: FontWeight.bold),
          ),
          backgroundColor: AppColors.primary,
          actions: const [
            CartIconAction(iconColor: AppColors.background),
            SizedBox(width: 8),
          ],
        ),
        body: Column(
          children: [
            _buildSearchBar(context),
            _buildCategoryTabs(),
            _buildProductsCountAndLayout(context),
            Expanded(
              child: TabBarView(
                children: categories.map((category) {
                  return _buildProductListForCategory(category.name);
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      color: AppColors.primary,
      child: TextField(
        textAlign: TextAlign.right,
        decoration: InputDecoration(
          hintText: 'ابحث عن المنتج...',
          hintStyle: const TextStyle(color: AppColors.textPrimary),
          fillColor: AppColors.cardBackground,
          filled: true,
          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
        ),
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return Container(
      color: AppColors.background,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      alignment: Alignment.centerRight,
      child: TabBar(
        isScrollable: true,
        indicatorPadding: EdgeInsets.zero,
        indicatorWeight: 0.1,
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.primary,
        ),
        labelColor: AppColors.background,
        unselectedLabelColor: AppColors.textPrimary,
        labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, fontFamily: 'Tajawal'),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontFamily: 'Tajawal'),
        tabAlignment: TabAlignment.start,
        dividerColor: Colors.transparent,
        tabs: categories.map((category) {
          return Tab(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [BoxShadow(color: AppColors.shadowColor)]),
              child: Text(category.name),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildProductsCountAndLayout(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '${products.length} منتج',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  if (!_isGridView) _toggleView();
                },
                child: Container(
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: _isGridView ? AppColors.primary : AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.grid_view_rounded,
                      color: _isGridView ? AppColors.background : AppColors.textPrimary),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () {
                  if (_isGridView) _toggleView();
                },
                child: Container(
                  padding: const EdgeInsets.all(6.0),
                  decoration: BoxDecoration(
                    color: !_isGridView ? AppColors.primary : AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(Icons.list_rounded,
                      color: !_isGridView ? AppColors.background : AppColors.textPrimary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProductListForCategory(String categoryName) {
    final filteredProducts = categoryName == AppStrings.all
        ? products
        : products.where((p) => p.category == categoryName).toList();

    if (filteredProducts.isEmpty) {
      return Center(
        child: Text(
          'لا توجد منتجات حالياً في فئة $categoryName.',
          style: const TextStyle(color: AppColors.textSecondary),
        ),
      );
    }

    return _isGridView
        ? GridView.builder(
      padding: const EdgeInsets.all(16.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.65,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: filteredProducts.length,
      itemBuilder: (context, index) {
        final product = filteredProducts[index];
        return _ProductGridItem(product: product);
      },
    )
        : ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: filteredProducts.length,
      itemBuilder: (context, index) {
        final product = filteredProducts[index];
        return _ProductListItem(product: product);
      },
    );
  }
}




class _ProductGridItem extends StatelessWidget {
  final Product product;
  const _ProductGridItem({required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => ProductDetailsScreen(product: product),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: "${product.imageUrl}".isEmpty ? Center(
                    child: Icon(Icons.image_outlined, size: 40, color: AppColors.textSecondary),
                  ):Image.network("${product.imageUrl}")
                ),
              ),
              const SizedBox(height: 8),

              Text(
                product.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.right,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
              ),

              const Padding(
                padding: EdgeInsets.symmetric(vertical: 4.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('4.5', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                    SizedBox(width: 4),
                    Icon(Icons.star, color: Colors.amber, size: 14),
                  ],
                ),
              ),

              Text(
                '${product.price.toStringAsFixed(2)} ر.س',
                textAlign: TextAlign.right,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),

              SizedBox(
                height: 35,
                child: ElevatedButton(
                  onPressed: () {
                    cartManager.addItem(product);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('تمت إضافة ${product.name} إلى السلة!'),
                        duration: const Duration(milliseconds: 700),
                        backgroundColor: AppColors.success,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: EdgeInsets.zero,
                  ),
                  child: const Text(
                    'أضف إلى السلة',
                    style: TextStyle(color: AppColors.background, fontSize: 14,fontFamily: 'Tajawal'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



class _ProductListItem extends StatelessWidget {
  final Product product;
  const _ProductListItem({required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => ProductDetailsScreen(product: product),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 90,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Center(
                  child: Icon(Icons.image_outlined, size: 30, color: AppColors.textSecondary),
                ),
              ),
              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.right,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    const   Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text('4.5', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                        SizedBox(width: 4),
                        Icon(Icons.star, color: Colors.amber, size: 12),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      '${product.price.toStringAsFixed(2)} ر.س',
                      textAlign: TextAlign.right,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: SizedBox(
                  height: 35,
                  child: ElevatedButton(
                    onPressed: () {
                      cartManager.addItem(product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('تمت إضافة ${product.name} إلى السلة!'),
                          duration: const Duration(milliseconds: 700),
                          backgroundColor: AppColors.success,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                    ),
                    child: const Text(
                      'أضف إلى السلة',
                      style: TextStyle(color: AppColors.background, fontSize: 14,fontFamily: 'Tajawal'),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}