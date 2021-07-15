import 'package:flutter/material.dart';

class mainDrawer extends StatelessWidget {
  const mainDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
      Container(
        child: Padding(
          padding: EdgeInsets.only(top: 50),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            
          ),
        ),
      ),
      SizedBox(height: 50,),
      ListTile(
        onTap: (){},
        leading: Icon(Icons.search,
        color: Colors.black,),
        title: Text("Pencarian"),
      ),
      ListTile(
        onTap: (){},
        leading: Icon(Icons.shopping_cart_outlined,
        color: Colors.black,),
        title: Text("Keranjang"),
      ),
      ListTile(
        onTap: (){},
        leading: Icon(Icons.question_answer_outlined,
        color: Colors.black,),
        title: Text("FAQ"),
      ),
      ListTile(
        onTap: (){},
        leading: Icon(Icons.help_center_outlined,
        color: Colors.black,),
        title: Text("Bantuan"),
      ),
      ],
    );
  }
}