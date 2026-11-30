import 'package:eccomerce_application/Models/authmodel.dart';
import 'package:eccomerce_application/Services/authservice.dart';
import 'package:flutter/foundation.dart';

class Authprovider extends ChangeNotifier {
  AuthModel? model;
  Future<void> userLogin({
    required String email,
    required String password,
  }) async {
    model=await Authservice.login(email: email, password: password);
    notifyListeners();
  }

  Future<void> userregister({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    model=await Authservice.register(
      name: name,
      email: email,
      password: password,
      phone: phone,
    );
    notifyListeners();
  }
}
