import 'package:flutter/material.dart';
import 'package:toku/models/number.dart';
import 'package:toku/components/item.dart';

class ColorsPage extends StatelessWidget {
  const ColorsPage({Key? key}) : super(key: key);
  final List<DataModel> colorList = const [
    DataModel(
        sound: "sounds/colors/white.wav",
        image: "assets/images/colors/color_white.png",
        jpName: "Shiro",
        enName: "White"),
    DataModel(
        sound: "sounds/colors/black.wav",
        image: "assets/images/colors/color_black.png",
        jpName: "Kuro",
        enName: "Black"),
    DataModel(
        sound: "sounds/colors/green.wav",
        image: "assets/images/colors/color_green.png",
        jpName: "Midori",
        enName: "Green"),
    DataModel(
        sound: "sounds/colors/gray.wav",
        image: "assets/images/colors/color_gray.png",
        jpName: "Gurē",
        enName: "Gray"),
    DataModel(
        sound: "sounds/colors/red.wav",
        image: "assets/images/colors/color_red.png",
        jpName: "Aka",
        enName: "Red"),
    DataModel(
        sound: "sounds/colors/brown.wav",
        image: "assets/images/colors/color_brown.png",
        jpName: "Chairo",
        enName: "Brown"),
    DataModel(
        sound: "sounds/colors/yellow.wav",
        image: "assets/images/colors/yellow.png",
        jpName: "Kiiro",
        enName: "Yellow"),
    DataModel(
        sound: "sounds/colors/dusty yellow.wav",
        image: "assets/images/colors/color_dusty_yellow.png",
        jpName: "Dasutiierō",
        enName: "Dusty Yellow"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xffFEF6DB),
        appBar: AppBar(
          title: const Text(
            'Colors',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: const Color(0xff46322B),
        ),
        body: ListView.builder(
            itemCount: colorList.length,
            itemBuilder: (context, index) {
              return Item(
                  color: const Color(0xff79359F), number: colorList[index]);
            }));
  }
}
