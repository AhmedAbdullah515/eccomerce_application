import 'package:dio/dio.dart';
import 'package:eccomerce_application/Models/cartModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Cartservice {
  static Dio dio = Dio();
  static Future<CartsModel> getcart() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/Cart",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return CartsModel.fromjson(response.data);
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }

  static Future<void> AddCart({
    required int productid,
    required int quantity,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");
       await dio.post(
        "https://e-shoppingapi.runasp.net/api/Cart",
        data: {"ProductId": productid, "Quantity": quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }

  static Future<void> UpdateCart({
    required int quantity,
    required int cartid,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");
      await dio.put(
        "https://e-shoppingapi.runasp.net/api/Cart/${cartid}",
        data: {"Quantity": quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }

  static Future<void> Delete({required int cartid}) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");
     await dio.delete(
        "https://e-shoppingapi.runasp.net/api/Cart/${cartid}",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioerror) {
      throw Exception(dioerror.message);
    } catch (othererror) {
      throw Exception(othererror.toString());
    }
  }
}
