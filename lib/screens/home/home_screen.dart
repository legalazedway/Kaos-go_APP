//import 'dart:js';

import "package:flutter/material.dart";
import 'package:kaos/constants.dart';
import 'package:kaos/main.dart';
import 'package:kaos/screens/_home.dart';
import 'package:kaos/screens/akun_saya.dart';
import 'package:kaos/screens/home/_drawer.dart';
import 'package:kaos/screens/wishlist.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);
  @override
  _BottomNaviState createState() => _BottomNaviState();
}

class _BottomNaviState extends State<HomeScreen>{
  
  int currentIndex = 0;
  final List<Widget> body =[
    Home(),
    wishlist(),
    akun(),
    
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(child: mainDrawer(),),
      appBar: buildAppBar(),
    body: body[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        fixedColor: Colors.black,
        onTap: ontap,
        currentIndex: currentIndex,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home,),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite,),
            label: 'Wishlist',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_outlined,),
            label: 'Profile',
          ),
          
        ],
      ),
    );        
  }

  AppBar buildAppBar() {
    return AppBar(
    elevation: 0,
    centerTitle: true,
    title: Image.asset('assets/images/logo.png', height: 100,width: 80, ),
    leading: Builder(
      builder: (context){
      return IconButton(
        onPressed: () => Scaffold.of(context).openDrawer(),
        icon: Icon(Icons.menu_outlined,
        color: Colors.black,
        ),
        );
    }),
    actions: [
      
    ],
    backgroundColor: Colors.white10,
  );
  }
  void ontap(int index){
    setState(() {
      currentIndex = index;
    });
  }
}
