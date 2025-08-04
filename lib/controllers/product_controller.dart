import 'package:get/get.dart';
import '../../api/fetch_products.dart';

class ProductController extends GetxController {
  bool isLoading = true;
  List<dynamic> productList = [];
  String error = '';

  @override
  void onInit() {
    fetchAllProducts();
    super.onInit();
  }

  Future<void> fetchAllProducts() async {
    try {
      isLoading = true;
      error = '';
      update();
      final products = await fetchProducts();
      productList = products;
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      update();
    }
  }
}
