class Cartmodel {
  final int id;
  final int productid;
  final String prodcutname;
  final double price;
  final String imageurl;
  final String description;
  final int quantity;

  Cartmodel({
    required this.id,
    required this.productid,
    required this.prodcutname,
    required this.price,
    required this.imageurl,
    required this.description,
    required this.quantity,
  });
}

class CartsModel {
  List<Cartmodel> carts;
  CartsModel({required this.carts});
  factory CartsModel.fromjson(Map<String, dynamic> json) {
    final templist = json["data"]
        .map<Cartmodel>(
          (cart) => Cartmodel(
            id: cart["id"],
            productid: cart["productId"],
            prodcutname: cart["productName"],
            price: cart["price"],
            imageurl: cart["image"],
            description: cart["description"],
            quantity: cart["quantity"],
          ),
        )
        .toList();
    return CartsModel(carts: templist);
  }
}
