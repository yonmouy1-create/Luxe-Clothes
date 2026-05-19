import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'product_model.dart';

class ProductService {
  Future<List<ProductModel>> readApiData() async {
    try {
      http.Response response = await http.get(
        Uri.parse(
          "https://raw.githubusercontent.com/ghjkdswe/clothing-api-/refs/heads/main/products.json",
        ),
      );

      if (response.statusCode == 200) {
        return compute(productModelFromJson, response.body);
      } else {
        throw Exception("Error status code: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
