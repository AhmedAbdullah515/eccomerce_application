import 'package:eccomerce_application/Models/productmodel.dart';
import 'package:eccomerce_application/Providers/cartprovider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class Productitem extends StatelessWidget {
  Productmodel Product;
  Productitem({required this.Product, super.key});

  @override
  Widget build(BuildContext context) {
    var providerobject = context.read<Cartprovider>();
    return SizedBox(
      width: .infinity,
      height: 200,
      child: Card(
        elevation: 10,
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Image.network(
              Product.imageurl,
              fit: BoxFit.contain,
              height: 150,
              width: 150,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.broken_image, size: 50, color: Colors.grey);
              },
            ),
            SizedBox(height: 10),
            Text(
              Product.name,
              style: TextStyle(fontSize: 20, fontWeight: .bold),
            ),
            SizedBox(height: 10),
            Row(
              crossAxisAlignment: .start,
              children: [
                Text(
                  "${Product.price}",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: .bold,
                    color: Colors.green,
                  ),
                ),
                SizedBox(width: 140),
                IconButton(
                  color: const Color.fromARGB(255, 46, 77, 102),
                  onPressed: () async {
                    await providerobject.AddCart(
                      Productid: Product.id,
                      quantity: 1,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Added Successfuly!")),
                    );
                  },
                  icon: Icon(Icons.shopping_cart, size: 50),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
