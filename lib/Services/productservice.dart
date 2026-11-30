import 'package:dio/dio.dart';
import 'package:eccomerce_application/Models/productmodel.dart';

class Productservice {
  static Dio dio = Dio();
  static Future<Products> getProducts() async {
    try {
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/products",
      );
      return Products.fromjson(response.data);
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }
}
