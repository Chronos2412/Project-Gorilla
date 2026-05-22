import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/widgets/app_background.dart';
import '../../../../shared/widgets/gorilla_panel.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,

        appBar: AppBar(
          title: const Text(
            'GORILLA REF',
            style: TextStyle(
              letterSpacing: 2,
              fontWeight: FontWeight.w900,
            ),
          ),

          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12),

              child: IconButton(
                onPressed: () {
                  context.push('/settings');
                },

                icon: Container(
                  padding: const EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    shape: BoxShape.circle,

                    border: Border.all(
                      color: const Color(0x99C89B3C),
                    ),
                  ),

                  child: const Icon(
                    Icons.settings,
                    color: Color(0xFFC89B3C),
                    size: 22,
                  ),
                ),
              ),
            ),
          ],
        ),

        body: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [
              const SizedBox(height: 12),

              // =========================
              // SUBTITLE
              // =========================

              const Text(
                'ELITE OFFICIATING SYSTEM',

                textAlign: TextAlign.center,

                style: TextStyle(
                  color: Color(0xFFD4AF37),
                  fontSize: 14,
                  letterSpacing: 4,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 28),

              // =========================
              // HERO PANEL
              // =========================

              const GorillaPanel(
                padding: EdgeInsets.symmetric(
                  vertical: 40,
                  horizontal: 24,
                ),

                child: Column(
                  children: [
                    Icon(
                      Icons.sports_basketball,
                      color: Color(0xFFE6C068),
                      size: 90,
                    ),

                    SizedBox(height: 24),

                    Text(
                      'GORILLA REF',

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2,
                        color: Color(0xFFE6C068),
                      ),
                    ),

                    SizedBox(height: 18),

                    Text(
                      'ELITE OFFICIATING SYSTEM',

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Color(0xFFB8B0A3),
                        fontSize: 14,
                        letterSpacing: 5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 34),

              // =========================
              // NEW GAME BUTTON
              // =========================

              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),

                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x44C89B3C),
                      blurRadius: 24,
                      spreadRadius: 1,
                    ),
                  ],
                ),

                child: ElevatedButton(
                  onPressed: () {
                    context.push('/create-game');
                  },

                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 6),

                    child: Text(
                      'NEW GAME',

                      style: TextStyle(
                        fontSize: 30,
                        letterSpacing: 2,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // =========================
              // HISTORY TITLE
              // =========================

              const Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: Color(0x55C89B3C),
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),

                    child: Text(
                      'PREVIOUS GAMES',

                      style: TextStyle(
                        color: Color(0xFFE6C068),
                        fontSize: 18,
                        letterSpacing: 2,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),

                  Expanded(
                    child: Divider(
                      color: Color(0x55C89B3C),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // =========================
              // EMPTY STATE
              // =========================

              Expanded(
                child: GorillaPanel(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Icon(
                        Icons.assignment_outlined,
                        size: 80,
                        color: Color(0x66E6C068),
                      ),

                      SizedBox(height: 24),

                      Text(
                        'No games yet',

                        style: TextStyle(
                          color: Color(0xFFB8B0A3),
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      SizedBox(height: 12),

                      Text(
                        'Your games will appear here.',

                        style: TextStyle(
                          color: Color(0x889E9E9E),
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}