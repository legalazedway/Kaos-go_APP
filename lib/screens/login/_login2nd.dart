import 'package:flutter/material.dart';
import 'package:kaos/constants.dart';
import 'package:kaos/screens/login/_login.dart';
import 'package:kaos/screens/home/home_screen.dart';

class Login2nd extends StatefulWidget {
  Login2nd({Key? key}) : super(key: key);

  @override
  _Login2ndState createState() => _Login2ndState();
}

class _Login2ndState extends State<Login2nd> {
  @override
  Widget build(BuildContext context) {Size size = MediaQuery.of(context).size;
    return Scaffold(body: Container(
      child: ListView(
        children: <Widget>[
          SizedBox(height: 50,),
          Center(child:
          Image.asset('assets/images/logo2.png',
          height: size.height * 0.3,) ,),
          SizedBox(height: 40,),
          Container(
            decoration: BoxDecoration(border: Border.all(color: kBackgroundColor),
            borderRadius: BorderRadius.circular(6),
            ),
            margin: EdgeInsets.symmetric(horizontal: 36),
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: TextField(
              cursorWidth: 1,
              decoration: InputDecoration(
                isDense: true, 
                border: InputBorder.none,
                focusedBorder: InputBorder.none),
            ),
          ),
          SizedBox(height: 15,),
          Container(
            decoration: BoxDecoration(border: Border.all(color: kBackgroundColor),
            borderRadius: BorderRadius.circular(6),
            ),
            margin: EdgeInsets.symmetric(horizontal: 36),
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: TextField(
              cursorWidth: 1,
              decoration: InputDecoration(
                isDense: true, 
                border: InputBorder.none,
                focusedBorder: InputBorder.none),
                obscureText: true,
            ),
          ),
          SizedBox(height: 25,),
        GestureDetector(
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) => HomeScreen()));
          },
          child: Container(
            height: 58,
            margin: EdgeInsets.symmetric(horizontal: 36),
            decoration: BoxDecoration(color: Colors.black,
            borderRadius: BorderRadius.circular(6)
            ),
            alignment: Alignment.center,
            child: Text('Login', style: TextStyle(color: Colors.white, fontSize:20 ,),),
          ),
        ),
        SizedBox(height: 10,),
        GestureDetector(
          onTap: () {},
          child: Container(
            height: 30,
            margin: EdgeInsets.symmetric(horizontal: 45),
            decoration: BoxDecoration(color: Colors.white, 
            borderRadius: BorderRadius.circular(6)
            ),
            alignment: Alignment.center,
            child: Text('forgot password?', style: TextStyle(color: kTextColor,),),
          ),
        ),
          ],
      ),
    ),);
  }
}