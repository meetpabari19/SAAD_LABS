import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      home: W05(),
    ),
  );
}

class W05 extends StatefulWidget {
  const W05({super.key});

  @override
  State<W05> createState() => _W05State();
}

class _W05State extends State<W05> with TickerProviderStateMixin {

bool _isPlay = false;
late AnimationController _controller;

@override
void initState(){
  _controller = AnimationController(
    vsync: this,
    duration: Duration(seconds: 1)
  );
  super.initState();
}

@override
void dispose(){
  _controller.dispose();
  super.dispose();
}

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Center(
        child : GestureDetector(
          onTap:(){
            if(_isPlay == false){
              _controller.forward();
              _isPlay = true;
            }else{
              _controller.reverse();
              _isPlay = false;
            }
          },
          child:AnimatedIcon(
            icon:AnimatedIcons.play_pause,
            progress: _controller,
            size:100
          )
        )
      ),
    );
  }
}