import 'dart:ui' as ui;
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:google_ml_kit/google_ml_kit.dart';
import 'package:flutter/services.dart';
import 'coordinates_translator.dart';

class PosePainter extends CustomPainter {
  PosePainter(this.poses, this.absoluteImageSize, this.rotation);

//  late Image _image;
  late ui.Image imagetoDraw;
  final _image = new Image.network(
      'https://www.google.com/images/branding/googlelogo/2x/googlelogo_color_120x44dp.png',);
  final List<Pose> poses;
  final Size absoluteImageSize;
  final InputImageRotation rotation;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0
      ..color = Colors.green;

    final leftPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..color = Colors.yellow;

    final rightPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..color = Colors.blueAccent;

      poses.forEach((pose) {
      pose.landmarks.forEach((_, landmark) {
        canvas.drawCircle(
            Offset(
              translateX(landmark.x, rotation, size, absoluteImageSize),
              translateY(landmark.y, rotation, size, absoluteImageSize),
            ),
            1,
            paint);
//            const image1 = Image(
//            image: NetworkImage('https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg'),);
//            canvas.drawImage(image1,
//            Offset(
//              translateX(landmark.x, rotation, size, absoluteImageSize),
//              translateY(landmark.y, rotation, size, absoluteImageSize),
//            ),
//            paint);
      });
//
//  _image = new Image.network(
//      'https://www.google.com/images/branding/googlelogo/2x/googlelogo_color_120x44dp.png',
//    );
  getImageFromAsset(){
    rootBundle.load("assets/kaos/baju_1.png").then( (bd) {
      Uint8List lst = new Uint8List.view(bd.buffer);
      ui.instantiateImageCodec(lst).then( (codec) {
        codec.getNextFrame().then(
                (frameInfo) {
//              ui.Image imagetoDraw;
              imagetoDraw = frameInfo.image;
              print ("bkImage instantiated: $imagetoDraw");
              const image1 = Image(
              image: NetworkImage('https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg'),
);
            }
      );
    });
  });
}


      for (Pose pose in poses) {
      // to access all landmarks
      pose.landmarks.forEach((_, landmark) {
      final type = landmark.type;
      final x = landmark.x;
      final y = landmark.y;
      });
  
      // to access specific landmarks
      final landmark1 = pose.landmarks[PoseLandmarkType.leftShoulder];
      
//      canvas.drawImage(image1, Offset(
//              translateX(landmark1!.x, rotation, size, absoluteImageSize),
//              translateY(landmark1.y, rotation, size, absoluteImageSize),
//            ),
//            paint);
//      final x = landmark.x;
//      final y = landmark.y;
}

      void paintLine(
          PoseLandmarkType type1, PoseLandmarkType type2, Paint paintType) {
        PoseLandmark joint1 = pose.landmarks[type1]!;
        PoseLandmark joint2 = pose.landmarks[type2]!;
        canvas.drawLine(
            Offset(translateX(joint1.x, rotation, size, absoluteImageSize),
                translateY(joint1.y, rotation, size, absoluteImageSize)),
            Offset(translateX(joint2.x, rotation, size, absoluteImageSize),
                translateY(joint2.y, rotation, size, absoluteImageSize)),
            paintType);
      }

      //Draw arms
      paintLine(
          PoseLandmarkType.leftShoulder, PoseLandmarkType.leftElbow, leftPaint);
      paintLine(
          PoseLandmarkType.leftElbow, PoseLandmarkType.leftWrist, leftPaint);
      paintLine(PoseLandmarkType.rightShoulder, PoseLandmarkType.rightElbow,
          rightPaint);
      paintLine(
          PoseLandmarkType.rightElbow, PoseLandmarkType.rightWrist, rightPaint);

      //Draw Body
      paintLine(
          PoseLandmarkType.leftShoulder, PoseLandmarkType.leftHip, leftPaint);
      paintLine(PoseLandmarkType.rightShoulder, PoseLandmarkType.rightHip,
          rightPaint);

      //Draw legs
      paintLine(
          PoseLandmarkType.leftHip, PoseLandmarkType.leftAnkle, leftPaint);
      paintLine(
          PoseLandmarkType.rightHip, PoseLandmarkType.rightAnkle, rightPaint);
    });
  }

  @override
  bool shouldRepaint(covariant PosePainter oldDelegate) {
    return oldDelegate.absoluteImageSize != absoluteImageSize ||
        oldDelegate.poses != poses;
  }
}