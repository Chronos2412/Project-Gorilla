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
    return Container(
      padding: padding,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),

        image: const DecorationImage(
          image: AssetImage(
            'assets/images/dark_basketball.png',
          ),
          fit: BoxFit.cover,
          opacity: 0.14,
        ),

        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xEE1A1A24),
            Color(0xEE0A0A0F),
          ],
        ),

        border: Border.all(
          color: const Color(0x88C89B3C),
          width: 1.6,
        ),

        boxShadow: const [
          BoxShadow(
            color: Color(0x33C89B3C),
            blurRadius: 26,
            spreadRadius: 2,
          ),
        ],
      ),

      child: child,
    );
  }
}