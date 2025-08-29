import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:farm_guide/constants/colors.dart';
import 'package:farm_guide/constants/textStyle.dart';
import 'package:farm_guide/models/product_model.dart';
import 'package:farm_guide/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.green3,
        elevation: 0,
        title: Text(
          "Shop",
          style: AppTextstyle.title1.copyWith(
            color: AppColors.primaryColor,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.shopping_cart,
              color: AppColors.primaryColor,
              size: 30,
            ),
          ),
          Text("  ")
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(15),
          child: DefaultTabController(
            length: 4,
            child: Column(
              children: <Widget>[
                ButtonsTabBar(
                  backgroundColor: AppColors.primaryColor,
                  unselectedBackgroundColor: AppColors.green3,
                  labelStyle: TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  unselectedLabelStyle: TextStyle(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                  borderWidth: 1,
                  borderColor: AppColors.primaryColor,
                  unselectedBorderColor: AppColors.primaryColor,
                  radius: 8,
                  buttonMargin: EdgeInsets.symmetric(horizontal: 10),
                  contentPadding: EdgeInsets.symmetric(horizontal: 15),
                  tabs: [
                    Tab(
                      icon: Icon(FontAwesomeIcons.carrot),
                      text: "Vegetables",
                    ),
                    Tab(
                      icon: Icon(FontAwesomeIcons.appleWhole),
                      text: "Fruits",
                    ),
                    Tab(
                      icon: Icon(FontAwesomeIcons.bowlRice),
                      text: "Rice",
                    ),
                    Tab(
                      icon: Icon(FontAwesomeIcons.seedling),
                      text: "Other",
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search...",
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Expanded(
                  child: StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection('products')
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      }

                      if (snapshot.hasError) {
                        return Center(child: Text('Error loading products'));
                      }

                      final products = snapshot.data?.docs
                              .map((doc) => ProductModel.fromJson(
                                  doc.data() as Map<String, dynamic>))
                              .toList() ??
                          [];

                      return TabBarView(
                        children: [
                          _buildProductGrid(_filterProductsByCategory(
                              products, 'Vegetables')),
                          _buildProductGrid(
                              _filterProductsByCategory(products, 'Fruits')),
                          _buildProductGrid(
                              _filterProductsByCategory(products, 'Rice')),
                          _buildProductGrid(_filterOtherProducts(products)),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<ProductModel> _filterProductsByCategory(
      List<ProductModel> products, String category) {
    return products
        .where((product) =>
            product.productCategory.toLowerCase() == category.toLowerCase())
        .toList();
  }

  List<ProductModel> _filterOtherProducts(List<ProductModel> products) {
    final mainCategories = ['Vegetables', 'Fruits', 'Rice'];
    return products
        .where((product) => !mainCategories.any((category) =>
            product.productCategory.toLowerCase() == category.toLowerCase()))
        .toList();
  }

  Widget _buildProductGrid(List<ProductModel> products) {
    if (products.isEmpty) {
      return Center(child: Text('No products available in this category'));
    }

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return _buildProductCard(product);
      },
    );
  }

  Widget _buildProductCard(ProductModel product) {
    return ProductCard(product: product);
  }
}
