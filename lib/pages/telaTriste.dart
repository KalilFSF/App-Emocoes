import 'package:flutter/material.dart';

class TelaTriste extends StatefulWidget {
  const TelaTriste({super.key});

  @override
  State<TelaTriste> createState() {
    return _TelaTristeState();
  }
}

class _TelaTristeState extends State<TelaTriste> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Humor Triste'),
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(seconds: 1),
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: const Icon(
                  Icons.sentiment_dissatisfied,
                  size: 80,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Hoje estou Triste.',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 30),
                duration: const Duration(seconds: 2),
                builder: (context, valor, child) {
                  return Icon(
                    Icons.water_drop,
                    size: 40 + valor,
                    color: Colors.blue,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}