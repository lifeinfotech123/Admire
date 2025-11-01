
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BeautifulLoader extends StatefulWidget {
  final double size;
  final Color primaryColor;
  final Color secondaryColor;
  final Duration duration;
  final double strokeWidth;

  const BeautifulLoader({
    Key? key,
    this.size = 100.0,
    this.primaryColor = Colors.blue,
    this.secondaryColor = Colors.lightBlueAccent,
    this.duration = const Duration(seconds: 2),
    this.strokeWidth = 5.0,
  }) : super(key: key);

  @override
  State<BeautifulLoader> createState() => _BeautifulLoaderState();
}

class _BeautifulLoaderState extends State<BeautifulLoader> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: widget.primaryColor.withOpacity(0.3),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Stack(
          children: [
            Center(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: _controller.value * 2 * 3.14159,
                    child: Container(
                      width: widget.size * 0.8,
                      height: widget.size * 0.8,
                      child: CircularProgressIndicator(
                        strokeWidth: widget.strokeWidth,
                        valueColor: AlwaysStoppedAnimation<Color>(widget.primaryColor),
                        backgroundColor: widget.secondaryColor.withOpacity(0.2),
                      ),
                    ),
                  );
                },
              ),
            ),
            Center(
              child: Container(
                width: widget.size * 0.6,
                height: widget.size * 0.6,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      widget.secondaryColor.withOpacity(0.3),
                      widget.primaryColor.withOpacity(0.1),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}