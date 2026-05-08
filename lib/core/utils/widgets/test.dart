import 'package:enayah_project/core/theme/app_colors.dart';
import 'package:enayah_project/core/utils/widgets/cat_filter.dart';
import 'package:enayah_project/core/utils/widgets/custom_header.dart';
import 'package:enayah_project/core/utils/widgets/v_product_card.dart';
import 'package:enayah_project/features/products/models/product_model.dart';
import 'package:enayah_project/features/products/services/product_local_service.dart';
import 'package:enayah_project/features/products/services/product_remote_service.dart';
import 'package:flutter/material.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final ProductService productService = ProductService();

  List<ProductModel> allProducts = [];
  List<ProductModel> searchResults = [];

  String searchText = "";
  String currentCategory = "الكل";

  List<ProductModel> products = [];

  void onSearchChanged(String value) {
    setState(() {
      searchText = value;
    });

    if (value.isEmpty) {
      setState(() {
        searchResults = [];
      });
      return;
    }

    final results = allProducts.where((product) {
      return product.name.toLowerCase().contains(value.toLowerCase());
    }).toList();

    setState(() {
      searchResults = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,

        body: SafeArea(
          child: Stack(
            children: [

              /// MAIN CONTENT
              Column(
                children: [

                  /// HEADER
                  CustomHeader(
                    onSearch: onSearchChanged,
                  ),

                  /// SEARCH RESULTS DROPDOWN SPACE (placeholder only)
                  const SizedBox(height: 5),

                  /// CATEGORIES
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 5,
                              height: 24,
                              decoration: BoxDecoration(
                                color: AppColors.primaryDark,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              "التصنيفات",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 18),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 14,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(color: AppColors.grey200),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.08),
                                blurRadius: 18,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: CategorySelector(
                            onCategorySelected: (selected) {
                              setState(() {
                                currentCategory = selected;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// PRODUCTS
                  Expanded(
                    child: StreamBuilder<List<ProductModel>>(
                      stream: currentCategory == "الكل"
                          ? productService.getAllDataStream()
                          : productService.getFilteredDataStream(currentCategory),

                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primaryDark,
                            ),
                          );
                        }

                        if (snapshot.hasError) {
                          return Center(
                            child: Text("حدث خطأ: ${snapshot.error}"),
                          );
                        }

                        if (!snapshot.hasData || snapshot.data!.isEmpty) {
                          return const Center(
                            child: Text("لا توجد منتجات"),
                          );
                        }

                        products = snapshot.data!;
                        allProducts = snapshot.data!;

                        return GridView.builder(
                          padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                          physics: const BouncingScrollPhysics(),
                          gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.68,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 18,
                          ),
                          itemCount: products.length,
                          itemBuilder: (context, index) {
                            return VProductCard(product: products[index]);
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),

              /// SEARCH OVERLAY (FIXED + FLOATING)
              if (searchText.isNotEmpty)
                Positioned(
                  top: 140,
                  left: 20,
                  right: 20,
                  child: Container(
                    constraints: const BoxConstraints(maxHeight: 250),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.15),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: searchResults.isEmpty
                        ? const Center(child: Text("لا توجد نتائج"))
                        : ListView.builder(
                      itemCount: searchResults.length,
                      itemBuilder: (context, index) {
                        final product = searchResults[index];

                        return ListTile(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              product.imageUrl,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                          ),
                          title: Text(product.name),
                          subtitle: Text("${product.price} ر.س"),
                        );
                      },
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