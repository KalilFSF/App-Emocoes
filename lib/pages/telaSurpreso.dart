import 'package:flutter/material.dart';

class TelaSurpreso extends StatefulWidget {
  const TelaSurpreso({super.key});

  @override
  State<TelaSurpreso> createState() {
    return _TelaSurpresoState();
  }
}

class _TelaSurpresoState extends State<TelaSurpreso> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Humor Surpreso'),
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(seconds: 1),
                width: 240,
                height: 240,
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(60),
                ),
                child: const Icon(
                  Icons.sentiment_very_satisfied,
                  size: 90,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Hoje estou Surpreso!',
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
                    Icons.star,
                    size: valor,
                    color: const Color.fromARGB(255, 255, 7, 255),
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