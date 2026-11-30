import 'package:eccomerce_application/Providers/authprovider.dart';
import 'package:eccomerce_application/Providers/cartprovider.dart';
import 'package:eccomerce_application/Providers/productprovider.dart';
import 'package:eccomerce_application/Screens/signup-page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context)=>Authprovider()),
        ChangeNotifierProvider(create: (context)=>Productprovider()),
        ChangeNotifierProvider(create: (context)=>Cartprovider()..getCarts())
        ],
      child:  MaterialApp(
        home: SignupPage(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
