import 'package:eccomerce_application/Models/cartModel.dart';
import 'package:eccomerce_application/Services/cartservice.dart';
import 'package:flutter/foundation.dart';

class Cartprovider extends ChangeNotifier {
  CartsModel? datamodel;
  Future<void> getCarts() async {
    datamodel = await Cartservice.getcart();
    notifyListeners();
  }

  Future<void> AddCart({required int Productid, required int quantity}) async {
    await Cartservice.AddCart(productid: Productid, quantity: quantity);
    await getCarts();
  }

  Future<void> updatecart({required int cartid, required int quantity}) async {
    await Cartservice.UpdateCart(quantity: quantity, cartid: cartid);
    await getCarts();
  }

  Future<void> Delete({required int cartid}) async {
    await Cartservice.Delete(cartid: cartid);
    await getCarts();
  }

  Future<void> increease({required int cartid, required int quantity}) async {
    await updatecart(cartid: cartid, quantity: quantity + 1);
  }

  Future<void> decrease({required int cartid, required int quantity}) async {
    if (quantity > 1) {
      await updatecart(cartid: cartid, quantity: quantity - 1);
    } else {
      await Delete(cartid: cartid);
    }
  }
}
