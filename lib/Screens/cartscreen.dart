import 'package:eccomerce_application/Providers/cartprovider.dart';
import 'package:eccomerce_application/Wedgets/cartitem.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class Cartscreen extends StatelessWidget {
  Cartscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            "CartScreen",
            style: TextStyle(
              fontSize: 40,
              fontWeight: .bold,
              color: Colors.white,
            ),
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 21, 49, 72),
      ),
      body: Consumer<Cartprovider>(
        builder: (context, value, child) {
          final data = value.datamodel?.carts;
          if (data == null) {
            // value.getCarts();
            return Center(
              child: Text(
                "No product Added yet",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: .bold,
                  color: Colors.black,
                ),
              ),
            );
          }
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Cartitem(cart: data[index]);
            },
          );
        },
      ),
    );
  }
}
