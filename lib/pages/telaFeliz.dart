import 'package:flutter/material.dart';

class TelaFeliz extends StatefulWidget {
  const TelaFeliz({super.key});

  @override
  State<TelaFeliz> createState() {
    return _TelaFelizState();
  }
}

class _TelaFelizState extends State<TelaFeliz> {
  bool mostrarCena = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Humor Feliz'),
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(seconds: 1),
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  color: Colors.yellow,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: const Icon(
                  Icons.sentiment_very_satisfied,
                  size: 80,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Hoje estou Feliz!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              AnimatedOpacity(
                opacity: mostrarCena ? 1 : 0,
                duration: const Duration(seconds: 1),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 30),
                  duration: const Duration(seconds: 2),
                  builder: (context, valor, child) {
                    return Icon(
                      Icons.wb_sunny,
                      size: 90 + valor,
                      color: Colors.orange,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}