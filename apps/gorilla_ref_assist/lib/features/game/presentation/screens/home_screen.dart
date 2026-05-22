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

        body: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),

            child: Padding(
              padding: const EdgeInsets.all(24),

              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height - 120,
                ),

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

                    const SizedBox(height: 18),

                    // =========================
                    // HERO PANEL
                    // =========================

                    GorillaPanel(
                      padding: const EdgeInsets.symmetric(
                        vertical: 40,
                        horizontal: 24,
                      ),

                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/gorilla_logo.png',
                            height: 230,
                          ),

                          const SizedBox(height: 24),

                          const Text(
                            'GORILLA REF',

                            textAlign: TextAlign.center,

                            style: TextStyle(
                              fontSize: 56,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 4,
                              color: Color(0xFFE6C068),
                            ),
                          ),

                          const SizedBox(height: 18),

                          const Text(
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

                    const SizedBox(height: 22),

                    // =========================
                    // LIVE MATCH STATUS
                    // =========================

                    GorillaPanel(
                      padding: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 22,
                      ),

                      child: Row(
                        children: [
                          // LIVE DOT

                          Container(
                            width: 14,
                            height: 14,

                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFFE53935),

                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x88E53935),
                                  blurRadius: 12,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 16),

                          // GAME STATUS

                          const Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,

                              children: [
                                Text(
                                  'LIVE MATCH',

                                  style: TextStyle(
                                    color: Color(0xFFE6C068),
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.5,
                                  ),
                                ),

                                SizedBox(height: 6),

                                Text(
                                  'Q1 • 10:00 • READY',

                                  style: TextStyle(
                                    color: Color(0xFFB8B0A3),
                                    fontSize: 14,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // TIMER ICON

                          Container(
                            padding: const EdgeInsets.all(14),

                            decoration: BoxDecoration(
                              shape: BoxShape.circle,

                              gradient: const LinearGradient(
                                colors: [
                                  Color(0x22E6C068),
                                  Color(0x11C89B3C),
                                ],
                              ),

                              border: Border.all(
                                color: const Color(0x88E6C068),
                              ),
                            ),

                            child: const Icon(
                              Icons.timer,
                              color: Color(0xFFE6C068),
                              size: 30,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 26),

                    // =========================
                    // NEW GAME BUTTON
                    // =========================

                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),

                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x44C89B3C),
                            blurRadius: 40,
                            spreadRadius: 4,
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

                    // =========================
                    // QUICK ACTIONS
                    // =========================

                    const SizedBox(height: 34),

                    Row(
                      children: [
                        Expanded(
                          child: _QuickActionCard(
                            icon: Icons.mic,
                            title: 'VOICE NOTES',
                          ),
                        ),

                        const SizedBox(width: 16),

                        Expanded(
                          child: _QuickActionCard(
                            icon: Icons.timer,
                            title: 'LIVE MATCH',
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    Row(
                      children: [
                        Expanded(
                          child: _QuickActionCard(
                            icon: Icons.description,
                            title: 'REPORTS',
                          ),
                        ),

                        const SizedBox(width: 16),

                        Expanded(
                          child: _QuickActionCard(
                            icon: Icons.bar_chart,
                            title: 'ANALYTICS',
                          ),
                        ),
                      ],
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

                    GorillaPanel(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          const Icon(
                            Icons.assignment_outlined,
                            size: 80,
                            color: Color(0x66E6C068),
                          ),

                          const SizedBox(height: 24),

                          const Text(
                            'No games yet',

                            style: TextStyle(
                              color: Color(0xFFB8B0A3),
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 12),

                          const Text(
                            'Your games will appear here.',

                            style: TextStyle(
                              color: Color(0x889E9E9E),
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String title;

  const _QuickActionCard({
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return GorillaPanel(
      padding: const EdgeInsets.symmetric(
        vertical: 22,
        horizontal: 16,
      ),

      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              shape: BoxShape.circle,

              gradient: const LinearGradient(
                colors: [
                  Color(0x33E6C068),
                  Color(0x11C89B3C),
                ],
              ),

              border: Border.all(
                color: const Color(0x88E6C068),
              ),
            ),

            child: Icon(
              icon,
              color: const Color(0xFFE6C068),
              size: 32,
            ),
          ),

          const SizedBox(height: 18),

          Text(
            title,

            textAlign: TextAlign.center,

            style: const TextStyle(
              color: Color(0xFFE6C068),
              fontWeight: FontWeight.w800,
              letterSpacing: 1.5,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}