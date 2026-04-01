import 'package:flutter/material.dart';
import 'dart:math' as math;


void main() {
  runApp(
    const MaterialApp(
      home:w05(),
    )
  );
}

class w05 extends StatefulWidget {
  const w05({super.key});

  @override
  State<w05> createState() => _w05State();
}

class _w05State extends State<w05> with TickerProviderStateMixin {
  bool selected = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        setState(() {
          selected = !selected;
        });
      },
      child:Center(
        child:AnimatedContainer(
          width: selected ? 200 : 100,
          height: selected ? 100 : 200,
          color: selected ? Colors.blueGrey : Colors.white,
          alignment: selected ? Alignment.center : AlignmentDirectional.topCenter,
          duration: const Duration(seconds:2),
          curve : Curves.fastOutSlowIn,
          child: const FlutterLogo(size:75),

        ),
      ),
    );
  }
}

