import 'package:flutter/material.dart';
import 'package:kaos/constants.dart';
import 'package:kaos/models/product.dart';
import 'package:kaos/screens/home/home_screen.dart';
import 'package:kaos/components/body.dart';  

class DetailScreen extends StatelessWidget {

  final Porduct product;
  const DetailScreen({
    Key? key, 
    required this.product
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF727276),
      appBar: buildAppBar(context),
      body: Body(product: product),
    );
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
      icon: Icon(
      Icons.arrow_back_ios_new,
      color: Colors.black,
      ),
      onPressed: () => Navigator.pop(context),

      ),
    );
  }
}