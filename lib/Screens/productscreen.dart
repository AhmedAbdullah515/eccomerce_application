import 'package:eccomerce_application/Providers/productprovider.dart';
import 'package:eccomerce_application/Screens/cartscreen.dart';
import 'package:eccomerce_application/Wedgets/productitem.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class Productscreen extends StatelessWidget {
  Productscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 31, 53, 70),
        title: Center(
          child: Text(
            "Products",
            style: TextStyle(
              fontSize: 30,
              fontWeight: .bold,
              color: Colors.white,
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Cartscreen()),
              );
            },
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: Consumer<Productprovider>(
        builder: (context, value, child) {
          final data = value.datamodel?.products;
          if (data == null) {
           value.GetProducts();
            return Center(
              child: CircularProgressIndicator(color: Colors.black),
            );
          }
          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 3,
              mainAxisSpacing: 3,
              childAspectRatio: 0.7,
            ),
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Productitem(Product: data[index]);
            },
          );
        },
      ),
    );
  }
}
