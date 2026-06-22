import 'package:flutter/material.dart';

class TelaBravo extends StatefulWidget {
  const TelaBravo({super.key});

  @override
  State<TelaBravo> createState() {
    return _TelaBravoState();
  }
}

class _TelaBravoState extends State<TelaBravo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Humor Bravo'),
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(seconds: 1),
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.mood_bad,
                  size: 90,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Hoje estou bravo!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              TweenAnimationBuilder<double>(
                tween: Tween(begin: -10, end: 10),
                duration: const Duration(milliseconds: 400),
                builder: (context, valor, child) {
                  return Transform.translate(
                    offset: Offset(valor, 0),
                    child: const Icon(
                      Icons.local_fire_department,
                      size: 100,
                      color: Colors.orange,
                    ),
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