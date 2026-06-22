import 'package:flutter/material.dart';

class TelaAnimado extends StatefulWidget {
  const TelaAnimado({super.key});

  @override
  State<TelaAnimado> createState() {
    return _TelaAnimadoState();
  }
}

class _TelaAnimadoState extends State<TelaAnimado> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Humor Animado'),
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(seconds: 1),
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(
                  Icons.bolt,
                  size: 90,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Hoje estou Animado!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              TweenAnimationBuilder<double>(
                tween: Tween(begin: 60, end: 120),
                duration: const Duration(seconds: 1),
                builder: (context, valor, child) {
                  return Icon(
                    Icons.flash_on,
                    size: valor,
                    color: Colors.deepOrange,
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