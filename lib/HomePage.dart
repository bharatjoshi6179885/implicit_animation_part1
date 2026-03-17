import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
 double mWidth = 100;
 double mHeight = 100;
 Color mColor = Colors.blue;
 double bRadius = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Implicit'),
      ),
      body: Center(
        child: InkWell(
          onTap: (){
            mWidth = Random().nextInt(200).toDouble();
            mHeight = Random().nextInt(200).toDouble();
            mColor = Colors.primaries[Random().nextInt(Colors.primaries.length-1)];
            bRadius = Random().nextInt(21).toDouble();
            setState(() {

            });
          },
          child: Center(
            child: AnimatedContainer(
              duration: Duration(milliseconds: 400),
              curve: Curves.decelerate,
              width: mWidth,
              height: mHeight,
              decoration: BoxDecoration(
                color: mColor,
                borderRadius: BorderRadius.circular(bRadius)
              ),
            ),
          ),
        ),
      ),
    );
  }
}
