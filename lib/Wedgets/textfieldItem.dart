import 'package:flutter/material.dart';

class Textfielditem extends StatelessWidget {
  TextEditingController controller = TextEditingController();
  final String lable;
  final Icon prefixIcon;
  final Icon ?sufixIcon;
  final bool obsecure;
  final String? Function(String?)? validator;
  Textfielditem({super.key,required this.lable, this.obsecure=false,required this.prefixIcon,required this.validator,required this.controller,this.sufixIcon});
  @override
  Widget build(BuildContext context)
   {
    return SizedBox(
       width: 300,
      child: Card(
        elevation: 6,
        child:TextFormField(
          controller: controller,
          obscureText: obsecure,
          validator: validator,
          decoration: InputDecoration(
            label: Text(lable,style: TextStyle(fontSize: 20,fontWeight: .bold),),
            prefixIcon: prefixIcon,
            suffixIcon: sufixIcon,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20)
            )
          ),
          
        )
      ),
    );
  }
}
