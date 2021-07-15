import 'package:flutter/material.dart';
import 'package:kaos/components/body.dart';
import 'package:kaos/screens/welcome/welcome_body.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: welcomeBody(),
      );
  }
}
