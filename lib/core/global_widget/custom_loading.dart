import 'package:flutter/material.dart';
import 'dart:math' as math;

class CustomLoading extends StatefulWidget {
  final double size;
  final Color color;

  const CustomLoading({
    super.key,
    this.size = 40.0,
    this.color = Colors.white,
  });

  @override
  State<CustomLoading> createState() => _CustomLoadingState();
}

class _CustomLoadingState extends State<CustomLoading> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            children: List.generate(8, (index) {
              final double angle = (index * 45) * math.pi / 180;
              final double opacity = ((_controller.value * 8 - index) % 8) / 8;
              
              return Positioned.fill(
                child: Transform.rotate(
                  angle: angle,
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Container(
                      width: widget.size * 0.15,
                      height: widget.size * 0.15,
                      decoration: BoxDecoration(
                        color: widget.color.withOpacity(0.2 + (opacity * 0.8)),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}
