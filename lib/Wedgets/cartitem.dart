
import 'package:eccomerce_application/Models/cartModel.dart';
import 'package:eccomerce_application/Providers/cartprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Cartitem extends StatelessWidget {
  Cartmodel cart;
  Cartitem({required this.cart, super.key});

  @override
  Widget build(BuildContext context) {
    var providerobject = context.read<Cartprovider>();
    return Card(
      margin: EdgeInsets.all(10),
      elevation: 10,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(20),
      ),
      child: ListTile(
        leading: Image.network(
          cart.imageurl,
          width: 100,
          height: 100,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return Icon(Icons.broken_image, size: 40, color: Colors.grey);
          },
        ),
        title: Text(
          cart.prodcutname,
          style: TextStyle(fontSize: 20, fontWeight: .bold),
        ),
        subtitle: Text(
          "${cart.price}",
          style: TextStyle(
            fontSize: 20,
            fontWeight: .bold,
            color: Colors.green,
          ),
        ),
        trailing: Row(
          mainAxisSize: .min,
          children: [
            IconButton(
              onPressed: () async {
                await providerobject.decrease(
                  cartid: cart.id,
                  quantity: cart.quantity,
                );
              },
              icon: Icon(Icons.remove, size: 20),
            ),
            SizedBox(width: 6),
            Text(
              "${cart.quantity}",
              style: TextStyle(
                fontSize: 10,
                fontWeight: .bold,
                color: Colors.black,
              ),
            ),
            SizedBox(width: 6),
            IconButton(
              onPressed: () async {
                await providerobject.increease(
                  cartid: cart.id,
                  quantity: cart.quantity,
                );
              },
              icon: Icon(Icons.add,size: 20,),
            ),
          ],
        ),
      ),
    );
  }
}
