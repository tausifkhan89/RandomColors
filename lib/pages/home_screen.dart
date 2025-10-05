import 'dart:math';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Color _boxColor = Colors.blue;
  var _fontSize = 20.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _boxColor,
        title: Text(
          'Color Changer',
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(10),
            height: 90,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _boxColor.withAlpha(60),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.black, width: 0.5),
            ),
            child: Text(
              "Font size is: $_fontSize",
              style: TextStyle(fontSize: _fontSize),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                height: 200,
                width: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: _boxColor,
                ),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => changeColor(),
            child: Text('Change the color.'),
          ),
        ],
      ),
    );
  }

  void changeColor() {
    setState(() {
      _fontSize = Random().nextInt(30) + 20;
      var red = Random().nextInt(256);
      var green = Random().nextInt(256);
      var blue = Random().nextInt(256);
      _boxColor = Color.fromARGB(255, red, green, blue);
    });
  }
}
