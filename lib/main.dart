import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const Emoji());
}

class Emoji extends StatefulWidget {
  const Emoji({super.key});

  @override
  State<Emoji> createState() => _EmojiState();
}

class _EmojiState extends State<Emoji> {
  var rd1 = 1;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.cyanAccent,
          title: const Center(child: Text('EMOJI'),),
        ),
        body:GestureDetector(
          onTap: (){
            var random2 = Random().nextInt(4) +1;
            setState(() {
              rd1 = random2;
            });
          },
          child: Center(
            child: Container(
              height: 300,
              width: 300,
              child: Image.asset('Image/E$rd1.jpg'),
            ),
          ),
        ),

      ),
    );
  }
}
