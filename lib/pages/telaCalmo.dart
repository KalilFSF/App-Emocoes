import 'package:flutter/material.dart';

class TelaCalmo extends StatefulWidget {
  const TelaCalmo({super.key});

  @override
  State<TelaCalmo> createState() {
    return _TelaCalmoState();
  }
}

class _TelaCalmoState extends State<TelaCalmo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Humor Calmo'),
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(seconds: 1),
                width: 230,
                height: 230,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Icon(
                  Icons.cloud,
                  size: 80,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Hoje estou Calmo.',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              TweenAnimationBuilder<double>(
                tween: Tween(begin: -30, end: 30),
                duration: const Duration(seconds: 3),
                builder: (context, valor, child) {
                  return Transform.translate(
                    offset: Offset(valor, 0),
                    child: const Icon(
                      Icons.cloud_queue,
                      size: 100,
                      color: Colors.blueGrey,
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