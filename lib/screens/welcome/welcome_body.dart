import 'package:flutter/material.dart';
import 'package:kaos/screens/welcome/welcome_background.dart';
import 'package:kaos/constants.dart';

class welcomeBody extends StatelessWidget {
  const welcomeBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Background(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[Text(
          "Welcome",
          style: TextStyle(fontWeight: FontWeight.bold),
          ),  
        Image.asset(
          'logo2.png', 
          height: size.height * 0.4,
          ),
        RoundButton(),
      ],
      ),
    );
  }
}

class RoundButton extends StatelessWidget {
  const RoundButton({
    Key? key,
  }) : super(key: key);


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Container(
      width: size.width * 0.8,
      child: ClipRRect(
        child: TextButton(
          onPressed: (){},
          child: Text(
            "LOGIN",
            style: TextStyle(color: Colors.white),
          ),
          style: TextButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 20, horizontal: 40),
            backgroundColor: Colors.black,
          ),
          ),
      ),
    );
  }
}