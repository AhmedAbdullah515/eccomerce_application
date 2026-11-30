import 'package:eccomerce_application/Models/productmodel.dart';
import 'package:eccomerce_application/Services/productservice.dart';
import 'package:flutter/foundation.dart';

class Productprovider extends ChangeNotifier {
  Products? datamodel;
  Future<void> GetProducts() async {
    datamodel = await Productservice.getProducts();
    notifyListeners();
  }
}
