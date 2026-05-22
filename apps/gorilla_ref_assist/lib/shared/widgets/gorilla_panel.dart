import 'dart:ui';

import 'package:flutter/material.dart';

class GorillaPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;

  const GorillaPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),

      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 12,
          sigmaY: 12,
        ),

        child: Container(
          padding: padding,

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),

            image: const DecorationImage(
              image: AssetImage(
                'assets/images/dark_basketball.png',
              ),
              fit: BoxFit.cover,
              opacity: 0.10,
            ),

            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,

              colors: [
                Color(0xDD1B1B24),
                Color(0xCC111118),
                Color(0xEE09090C),
              ],
            ),

            border: Border.all(
              color: const Color(0x99E6C068),
              width: 1.6,
            ),

            boxShadow: const [
              BoxShadow(
                color: Color(0x33C89B3C),
                blurRadius: 30,
                spreadRadius: 2,
              ),

              BoxShadow(
                color: Color(0x11000000),
                blurRadius: 20,
                spreadRadius: 4,
              ),
            ],
          ),

          child: child,
        ),
      ),
    );
  }
}