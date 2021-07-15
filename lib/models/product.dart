import 'package:flutter/material.dart';

class Porduct{
  final String image, title, description;
  final int price, size, id;
  final Color color;
  Porduct({
   required this.image,
   required this.title,
   required this.description,
   required this.price,
   required this.size,
   required this.id,
   required this.color,
  });
}


List<Porduct> products = [
  Porduct(
    id: 1,
    title: "White off",
    price: 123,
    size: 12,
    description: dummyText,
    image: "assets/images/baju_1.png",
    color: Color(0xFF727276),
  ),
  Porduct(
    id: 2,
    title: "Black djarom",
    price: 113,
    size: 33,
    description: dummyText,
    image: "assets/images/baju_2.png",
    color: Color(0xFF727276),
  ),
  Porduct(
    id: 3,
    title: "Yello cloow",
    price: 113,
    size: 33,
    description: dummyText,
    image: "assets/images/baju_3.png",
    color: Color(0xFF727276),
  ),
  Porduct(
    id: 4,
    title: "Green green grass",
    price: 113,
    size: 33,
    description: dummyText,
    image: "assets/images/baju_4.png",
    color: Color(0xFF727276),
  ),
  Porduct(
    id: 5,
    title: "Red pinky",
    price: 113,
    size: 33,
    description: dummyText,
    image: "assets/images/baju_5.png",
    color: Color(0xFF727276),
  ),
  Porduct(
    id: 6,
    title: "w00dy green",
    price: 113,
    size: 33,
    description: dummyText ,
    image: "assets/images/baju_6.png",
    color: Color(0xFF727276),
  ),
];

String dummyText = 
        "Proyek telematika adalah suatu proyek dengan kapasitas 60 person";