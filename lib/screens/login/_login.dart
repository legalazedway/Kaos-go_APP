import 'package:flutter/material.dart';
import 'package:kaos/constants.dart';
import 'package:kaos/screens/home/home_screen.dart';
import 'package:kaos/screens/login/_login2nd.dart';

class LoginPage extends StatefulWidget {
  LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(body: Container(
      child: ListView(
        children: <Widget>[
          SizedBox(height: 50,),
          Center(child:
          Image.asset('assets/images/logo2.png',
          height: size.height * 0.6,) ,),
        SizedBox(height: 20,),
        GestureDetector(
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) => Login2nd()));
          },
          child: Container(
            height: 58,
            margin: EdgeInsets.symmetric(horizontal: 45),
            decoration: BoxDecoration(color: Colors.black,
            borderRadius: BorderRadius.circular(6)
            ),
            alignment: Alignment.center,
            child: Text('Login', style: TextStyle(color: Colors.white, fontSize:20),),
          ),
        ),
        SizedBox(height: 10,),
        GestureDetector(
          onTap: () {},
          child: Container(
            height: 58,
            margin: EdgeInsets.symmetric(horizontal: 45),
            decoration: BoxDecoration(color: Colors.white, 
            borderRadius: BorderRadius.circular(6)
            ),
            alignment: Alignment.center,
            child: Text('Signup', style: TextStyle(color: Colors.black, fontSize:20),),
          ),
        ),
        
        ],
      ),
    ),);
  }
}