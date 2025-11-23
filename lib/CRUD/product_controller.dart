import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:m14_assignment_api_crud/CRUD/model/product_model.dart';
import 'package:m14_assignment_api_crud/CRUD/utils/urls.dart';

class ProductController {
  List<Data> products = [];
  bool isLoading = true;

  Future<dynamic> fetchProducts() async {
    final response = await http.get(Uri.parse(Urls.readProduct));

    if (response.statusCode == 200) {
      isLoading = false;
      final data = jsonDecode(response.body);
      ProductModel model = ProductModel.fromJson(data);
      products = model.data ?? [];
    }
  }

  Future<bool> deleteProduct(String productId) async {
    final response = await http.get(Uri.parse(Urls.deleteProduct(productId)));
    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }

  Future<bool> createProduct(Data data) async {
    final response = await http.post(
      Uri.parse(Urls.createProduct),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "ProductName": data.productName,
        "ProductCode": DateTime.now().millisecondsSinceEpoch,
        "Img": data.img,
        "Qty": data.qty,
        "UnitPrice": data.unitPrice,
        "TotalPrice": data.totalPrice,
      }),
    );
    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }

  Future<bool> editProduct(Data data) async {
    final response = await http.post(
      Uri.parse(Urls.editProduct(data.sId!)),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "ProductName": data.productName,
        "ProductCode": data.productCode,
        "Img": data.img,
        "Qty": data.qty,
        "UnitPrice": data.unitPrice,
        "TotalPrice": data.totalPrice,
      }),
    );
    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }
}
