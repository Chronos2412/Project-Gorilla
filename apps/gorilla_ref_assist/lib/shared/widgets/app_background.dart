import 'package:flutter/material.dart';

class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topCenter,
          radius: 1.5,
          colors: [
            Color(0xFF23232F),
            Color(0xFF111118),
            Color(0xFF070709),
          ],
          stops: [0.0, 0.45, 1.0],
        ),
      ),

      child: Stack(
        children: [
          // GOLD ATMOSPHERIC GLOW

          Positioned(
            top: -120,
            left: -80,

            child: Container(
              width: 260,
              height: 260,

              decoration: BoxDecoration(
                shape: BoxShape.circle,

                color: const Color(0x22C89B3C),

                boxShadow: const [
                  BoxShadow(
                    color: Color(0x44C89B3C),
                    blurRadius: 120,
                    spreadRadius: 40,
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            bottom: -140,
            right: -100,

            child: Container(
              width: 280,
              height: 280,

              decoration: BoxDecoration(
                shape: BoxShape.circle,

                color: const Color(0x11E6C068),

                boxShadow: const [
                  BoxShadow(
                    color: Color(0x33E6C068),
                    blurRadius: 140,
                    spreadRadius: 50,
                  ),
                ],
              ),
            ),
          ),

          child,
        ],
      ),
    );
  }
}