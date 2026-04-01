import 'package:flutter/material.dart';
import 'dart:math' as math;


void main() {
  runApp(const w05());
}

class w05 extends StatefulWidget {
  const w05({super.key});

  @override
  State<w05> createState() => _w05State();
}

class _w05State extends State<w05> with TickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this
  )..repeat();

  @override
  void dispose(){
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
          animation: _controller,
          child : const FlutterLogo(
            size:100
          ),
          builder: (BuildContext context , Widget? child){
            return Transform.rotate(
              angle: _controller.value * 2.0 * math.pi,
              child : child,
            );
          })
    );
  }
}

