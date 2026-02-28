import 'package:flutter/material.dart';
import 'dart:math' as math;

class AnimaceWidget extends StatefulWidget {
  final String type;
  const AnimaceWidget({super.key, required this.type});

  @override
  State<AnimaceWidget> createState() => _EyeAnimationWidgetState();
}

class _EyeAnimationWidgetState extends State<AnimaceWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this, 
      duration: Duration(seconds: widget.type.contains('fast') ? 1 : 3)
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        double t = _controller.value;//t je čas na animace 
        Offset posun = Offset.zero;

        if (widget.type == 'up_down') {
          posun = Offset(0, math.sin(t * 2 * math.pi) * 3);
        } else if (widget.type == 'left_right' || widget.type == 'fast_left_right') {
          posun = Offset(math.sin(t * 2 * math.pi) * 7.5, 0);
        } else if (widget.type == 'circle') {
          posun = Offset(math.cos(t * 2 * math.pi), math.sin(t * 2 * math.pi)) * 3;
        } else if (widget.type == 'diagonal_1') {
          double val = math.sin(t * 2 * math.pi);
          posun = Offset(val * 2.0, val * 0.5) * 4.5;
        } else if (widget.type == 'diagonal_2') {
          double val = math.sin(t * 2 * math.pi);
          posun = Offset(-val * 2.0, val * 0.5) * 4.5;
        } else if (widget.type == 'square') {
          if (t < 0.25) { posun = Offset(-1 + (t * 8), -1); }
          else if (t < 0.5) { posun = Offset(1, -1 + ((t - 0.25) * 8)); }
          else if (t < 0.75) { posun = Offset(1 - ((t - 0.5) * 8), 1); }
          else { posun = Offset(-1, 1 - ((t - 0.75) * 8)); }
          posun *= 3;
        } else if (widget.type == 'infinity') {
          posun = Offset(math.sin(t * 2 * math.pi), math.sin(t * 4 * math.pi) / 2) * 4;
        } else if (widget.type == 'zigzag') {
          posun = Offset(-1.5 + (t * 3), math.sin(t * 10 * math.pi) * 0.5);
        } else if (widget.type == 'u_shape') {
          double angle = math.pi * (t);
          posun = Offset(math.cos(angle + math.pi), math.sin(angle)) * 1.8;
        } else if (widget.type == 'expand') {
          return Center(
            child: Container(
              width: 40 + (math.sin(t * 2 * math.pi).abs() * 100),
              height: 40 + (math.sin(t * 2 * math.pi).abs() * 100),
              decoration: const BoxDecoration(color: Colors.blue, shape: BoxShape.circle),
            ),
          );
        } else if (widget.type == 'spiral') {
          double r = t;
          posun = Offset(math.cos(t * 6 * math.pi) * r, math.sin(t * 6 * math.pi) * r);
        } else if (widget.type == 'wave') {
          posun = Offset(-1.5 + (t * 3), math.sin(t * 2 * math.pi * 2) * 0.8);
        } else if (widget.type == 'fast_blinking') {
          double visibility = (math.sin(t * 2 * math.pi * 10) > 0) ? 1.0 : 0.0;
          return Center(
            child: Opacity(
              opacity: visibility,
              child: Container(
                width: 60, height: 60,
                decoration: const BoxDecoration(color: Colors.blue, shape: BoxShape.circle),
              ),
            ),
          );
        } else if (widget.type == 'hourglass') {
          if (t < 0.25) 
          { posun = Offset(-1 + (t * 8), -1); 
          }else if (t < 0.5) { 
            double progress = (t - 0.25) * 4;
            posun = Offset(1 - (progress * 2), -1 + (progress * 2)); 
          }else if (t < 0.75) { 
            posun= Offset(-1 + ((t - 0.5) * 8), 1); 
          }else { double progress = (t - 0.75) * 4; 
            posun = Offset(1 - (progress * 2), 1 - (progress * 2)); 
          }posun *= 1.5;
        } else if (widget.type == 'relax' ) {
          return const Center(
            child: Text("Zavři oči a odpočívej",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 70, 133, 165),
              ),
              textAlign: TextAlign.center,
            ),
          );
        }else if (widget.type == 'palming') {
          return const Center(
            child: Text(
              "Zahřej ruce a dej je na očí",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 70, 133, 165),
              ),
              textAlign: TextAlign.center,
            ),
          );
        } else if (widget.type == 'tenis') {
        
        } else if (widget.type == 'rhombus') {
          if (t < 0.25) { posun = Offset(t * 4, -1 + (t * 4)); }
          else if (t < 0.5) { posun = Offset(1 - (t - 0.25) * 4, (t - 0.25) * 4); }
          else if (t < 0.75) { posun = Offset(-(t - 0.5) * 4, 1 - (t - 0.5) * 4); }
          else { posun = Offset(-1 + (t - 0.75) * 4, -(t - 0.75) * 4); }
          posun *= 1.5;
        } else if (widget.type == 'random') {
          math.Random rng = math.Random((t * 4).floor());
          posun = Offset(rng.nextDouble() * 2 - 1, rng.nextDouble() * 2 - 1) * 2;
        } else if (widget.type == 'cross') {
          if (t < 0.5) {
            posun = Offset(math.sin(t * 4 * math.pi), 0);
          } else {
            posun = Offset(0, math.sin(t * 4 * math.pi));
          }
          posun *= 1.5;
        }

        return Transform.translate(
          offset: Offset(posun.dx * 60, posun.dy * 60),
          child: Container(
            width: 60, height: 60,
            decoration: const BoxDecoration(
              color: Colors.blue, 
              shape: BoxShape.circle, 
              boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 8)]
            ),
          ),
        );
      },
    );
  }
}