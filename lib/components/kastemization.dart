import 'dart:async';
//import 'dart:js';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kaos/models/product.dart';
import 'package:kaos/screens/welcome/welcome_background.dart';
import 'dart:io';
import 'package:flutter_web_browser/flutter_web_browser.dart';
import 'package:kaos/components/fitting.dart';



class kastemi extends StatefulWidget {
  kastemi({Key? key}) : super(key: key);

  @override
  _kastemiState createState() => _kastemiState();
}

class _kastemiState extends State<kastemi> {
  Future<void> openBrowserTab() async {
    await FlutterWebBrowser.openWebPage(url: "https://4ediz.csb.app/");
  }

  List<BrowserEvent> _events = [];

  StreamSubscription<BrowserEvent>? _browserEvents;

  @override
  void initState() {
    super.initState();

    _browserEvents = FlutterWebBrowser.events().listen((event) {
      setState(() {
        _events.add(event);
      });
    });
  }
  
  Offset offset = Offset.zero;
  @override
  void dispose() {
    _browserEvents?.cancel();
    super.dispose();
  }
  String imagePath = "";
  final picker = ImagePicker();
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: buildAppBar(context),
      body: Container(
      child: ListView(
        children: <Widget>[
          SizedBox(height: 90,),
          Center(child:
          Image.asset('assets/images/baju_1.png',
          height: size.height * 0.4,
          ) ,
          ),
          Container(
          child: 
          Row(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(55),
                child: Column(
                  children: [
                    Container(
              height: 45,
              margin: EdgeInsets.symmetric(horizontal: 45),
              child: SizedBox(
                height: 50,
                child: FlatButton(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                color: Colors.black,
                  onPressed: () => openBrowserTab(),
                  child: Text('Import Images'.toUpperCase(),
                   style: TextStyle(
                     color: Colors.white, 
                     fontSize:20),
                     ),
                ),
                    ),
                    ),
                  ]),
              ),
            ],
          ),
           ), 
           imagePath !="" ?
            Container(
              child: Stack(
                children: <Widget>[
                  Positioned(
                    top: offset.dy,
                    left: offset.dx,
                    child: GestureDetector(
                    child: Image.file(File(imagePath),
                    width: MediaQuery.of(context).size.width,
                    ),
                    onLongPress: () => print('Long Press'),
                    onPanUpdate: (details){
                      setState(() {
                        offset = Offset(offset.dx + details.delta.dx,
                        offset.dy + details.delta.dy);
                      });
                    },
                  ),
                  ),
                ],
                ),
            )
            : Container(),
            Column(
              children: [
            Container(
              height: 45,
              margin: EdgeInsets.symmetric(horizontal: 45),
              child: SizedBox(
                height: 50,
                child: FlatButton(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                color: Colors.black,
                onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PoseDetectorView())
              );
                },
                child: Text("Fit Now!".toUpperCase(),
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                ),
                ),
              )
              ),
              ]),
           ],
      ),
    ),
    );
  }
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