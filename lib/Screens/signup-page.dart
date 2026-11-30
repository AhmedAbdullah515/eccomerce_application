import 'package:eccomerce_application/Providers/authprovider.dart';
import 'package:eccomerce_application/Screens/loginPage.dart';
import 'package:eccomerce_application/Wedgets/textfieldItem.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatelessWidget {
  SignupPage({super.key});
  final namecontrolller = TextEditingController();
  final emailcontroller = TextEditingController();
  final phonecontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  final formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var providerobject = context.read<Authprovider>();
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Center(
            child: Form(
              key: formkey,
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  SizedBox(height: 30),
                  Text(
                    "Signup Page",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: .bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 30),
                  Textfielditem(
                    lable: "name..",
                    prefixIcon: Icon(Icons.person),
                    controller: namecontrolller,

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "enter valid name";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Textfielditem(
                    lable: "email..",
                    prefixIcon: Icon(Icons.email),
                    controller: emailcontroller,

                    validator: (value) {
                      if (value == null ||
                          value.isEmpty ||
                          !value.contains('@')) {
                        return "enter valid email";
                      }
                      return null;
                    },
                  ),
                  Textfielditem(
                    lable: "password..",
                    prefixIcon: Icon(Icons.lock),
                    obsecure: true,
                    controller: passwordcontroller,

                    validator: (value) {
                      if (value == null || value.isEmpty || value.length < 8) {
                        return "enter valid password";
                      }
                      return null;
                    },
                  ),
                  Textfielditem(
                    lable: "phone..",
                    prefixIcon: Icon(Icons.mobile_friendly),
                    controller: phonecontroller,

                    validator: (value) {
                      if (value == null || value.isEmpty || value.length < 11) {
                        return "enter valid phone";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 30),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 11, 35, 55),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20))
                    ),
                    onPressed: () async {
                      if (formkey.currentState!.validate()) {
                        await providerobject.userregister(
                          name: namecontrolller.text,
                          email: emailcontroller.text,
                          password: passwordcontroller.text,
                          phone: phonecontroller.text,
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
                              builder: (context) => Loginpage(),
                            ),
                          );
                        }
                      }
                    },
                    child: Text("Signup",style: TextStyle(fontSize: 30,fontWeight: .bold,color: Colors.white),),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
