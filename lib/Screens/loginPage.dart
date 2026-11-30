import 'package:eccomerce_application/Providers/authprovider.dart';
import 'package:eccomerce_application/Screens/productscreen.dart';
import 'package:eccomerce_application/Wedgets/textfieldItem.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class Loginpage extends StatelessWidget {
  Loginpage({super.key});
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  final formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var providerobject = context.read<Authprovider>();
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Center(
          child: Form(
            key: formkey,
            child: Column(
              mainAxisAlignment: .center,
              children: [
                SizedBox(height: 30),
                Text(
                  "Login Page",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: .bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 30),
                Textfielditem(
                  lable: "email..",
                  prefixIcon: Icon(Icons.email),
                  validator: (value) {
                    if (value == null ||
                        value.isEmpty ||
                        !value.contains('@')) {
                      return "enter valid email";
                    }
                    return null;
                  },
                  controller: emailcontroller,
                ),
                SizedBox(height: 30),
                Textfielditem(
                  lable: "password..",
                  prefixIcon: Icon(Icons.lock),
                  validator: (value) {
                    if (value == null || value.isEmpty || value.length < 8) {
                      return "enter valid password";
                    }
                    return null;
                  },
                  controller: passwordcontroller,
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 24, 45, 61),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20))
                  ),
                  onPressed: () async {
                    if (formkey.currentState!.validate()) {
                      await providerobject.userLogin(
                        email: emailcontroller.text,
                        password: passwordcontroller.text,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(providerobject.model?.message ?? ""),
                        ),
                      );
                      if (providerobject.model?.status == true) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Productscreen(),
                          ),
                        );
                      }
                    }
                  },
                  child:Text("Login",style: TextStyle(fontSize:20,fontWeight: .bold,color: Colors.white),),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
