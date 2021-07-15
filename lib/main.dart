import 'package:flutter/material.dart';
import 'package:kaos/constants.dart';
import 'package:kaos/screens/home/home_screen.dart';
import 'package:kaos/screens/login/_login2nd.dart';
import 'package:kaos/screens/welcome/welcome_screen.dart';
import 'package:kaos/screens/login/_login.dart';
import 'package:camera/camera.dart';

List<CameraDescription> cameras = [];
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  cameras = await availableCameras();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kaus-ion',
      theme: ThemeData(
       primaryColor: Colors.grey,
       textTheme: Theme.of(context).textTheme.apply(bodyColor: kTextColor),
       visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: LoginPage(),
    );
  }
}