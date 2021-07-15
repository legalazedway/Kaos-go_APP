import 'package:flutter/material.dart';
import 'package:kaos/constants.dart';
import 'package:kaos/models/product.dart';


class ProductTitleWithImage extends StatelessWidget {
  const ProductTitleWithImage({
    Key? key,
    required this.product,
  }) : super(key: key);

  final Porduct product;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text('KaosGo',
        style: TextStyle(color: Colors.black),
        ),
        Text(product.title, 
        style: 
        Theme.of(context)
        .textTheme
        .headline4
        ?.copyWith(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: kDefaultPadding,),
        Row(
          children: <Widget>[
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(text: "Price\n"),
                  TextSpan(
                    text: "\RP${product.price}",
                    style: Theme.of(context)
                    .textTheme
                    .headline4
                    ?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                ], 
                ),
                ),
                Expanded(
                  child: Image.asset(
                    product.image,
                    fit: BoxFit.fill,
                    )
                  ),
          ]
        ),

      ],
    ),
    );
  }
}