import "package:flutter/material.dart";
import "package:flutter_application_1/presentation/widgets/product_card.dart";

import 'package:get/get.dart';
import '../../controllers/product_controller.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  // normal state
  // late Future<List<dynamic>> _futureProducts;
  // @override
  // void initState() {
  //   super.initState();
  //   _futureProducts = fetchProducts();
  // }

  //getX state
  final ProductController productController = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products Page"),
      ),
      body: GetBuilder<ProductController>(
        builder: (controller) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.error.isNotEmpty) {
            return Center(child: Text("Error: ${controller.error}"));
          }

          return RefreshIndicator(
            onRefresh: () => controller.fetchAllProducts(),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: GridView.builder(
                itemCount: controller.productList.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 0.6,
                ),
                itemBuilder: (context, index) {
                  final product = controller.productList[index];
                  return ProductCard(product: product);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
