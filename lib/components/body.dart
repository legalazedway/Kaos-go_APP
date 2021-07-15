import 'package:flutter/material.dart';
import 'package:kaos/components/kastemization.dart';
import 'package:kaos/constants.dart';
import 'package:kaos/models/product.dart';
import 'package:kaos/components/product_image_with_title.dart';

class Body extends StatelessWidget {
  final Porduct product;
  const Body({ 
    Key? key, 
    required this.product,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          SizedBox(
            height: size.height,
            child: Stack(
            children: <Widget>[
              Container(
                margin: EdgeInsets.only(top: size.height *0.3),
                padding: EdgeInsets.only(
                top: size.height * 0.12,
                left: kDefaultPadding,
                right: kDefaultPadding,
                ),
                height: 500,
                decoration: BoxDecoration(color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                ),
                child: Column(
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Color"), 
                          Row(
                            children: <Widget>[
                              ColorDot(color: Colors.black, 
                              isSelected: true,
                              ),
                              ColorDot(color: Colors.red,
                              isSelected: true,
                              ),
                              ColorDot(color: Colors.green,
                              isSelected: true,
                              ),
                              ColorDot(color: Colors.yellow,
                              isSelected: true,
                              ),
                              ColorDot(color: Colors.purple,
                              isSelected: true,
                              ),
                            ],
                          ),
                          CartCounter(),
                      ],
                      ),
                    ],
                    ),
                  ],
                ),
                ),
                ProductTitleWithImage(product: product)  
            ],
            ),
          )
        ],
      ),
      
    );
  }
}

class ColorDot extends StatelessWidget {
  final Color color;
  final bool isSelected;
  const ColorDot({
    Key? key,
    required this.color,
    this.isSelected = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin : EdgeInsets.only(
      top: kDefaultPadding / 4,
      right: kDefaultPadding / 2
      ),
      padding: EdgeInsets.all(2.5),
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? color : Colors.transparent,
        )
      ),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
      );
  }
}

class CartCounter extends StatefulWidget {
  const CartCounter(
    {
     Key? key,
     }) : super(key: key);
  
  @override
  _CartCounterState createState() => _CartCounterState();
}

class _CartCounterState extends State<CartCounter> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
    //  onTap: () => customization(),
      child: Container(
        margin: EdgeInsets.only(top: kDefaultPadding * 6),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
          child: Row(
            children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(0),
                            child: SizedBox(
                              height: 50,
                              child: FlatButton(
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                              color: Colors.black,
                              onPressed: () {
                                Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) => kastemi()));
                              },
                              child: Text("Customize Now!".toUpperCase(),
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              ),
                              ),
                            ),
                          ),
                        ],
                      ),
        ),
      ),
    );
  }
}