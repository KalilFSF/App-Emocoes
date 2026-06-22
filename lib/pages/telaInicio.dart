import 'package:flutter/material.dart';
import 'telaAnimado.dart';
import 'telaCalmo.dart';
import 'telaFeliz.dart';
import 'telaBravo.dart';
import 'telaTriste.dart';
import 'telaSurpreso.dart';

class TelaInicio extends StatelessWidget {
  const TelaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mood App'),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.mood,
                  size: 80,
                  color: Colors.orange,
                ),
                const SizedBox(height: 20),
                const Text(
                  'Mood App',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Escolha um humor para visualizar uma cena animada.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const TelaFeliz();
                        },
                      ),
                    );
                  },
                  icon: const Icon(Icons.sentiment_very_satisfied),
                  label: const Text('Feliz'),
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const TelaCalmo();
                        },
                      ),
                    );
                  },
                  icon: const Icon(Icons.cloud),
                  label: const Text('Calmo'),
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const TelaAnimado();
                        },
                      ),
                    );
                  },
                  icon: const Icon(Icons.bolt),
                  label: const Text('Animado'),
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const TelaTriste();
                        },
                      ),
                    );
                  },
                  icon: const Icon(Icons.sentiment_dissatisfied),
                  label: const Text('Triste'),
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const TelaBravo();
                        },
                      ),
                    );
                  },
                  icon: const Icon(Icons.mood_bad),
                  label: const Text('Bravo'),
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return const TelaSurpreso();
                        },
                      ),
                    );
                  },
                  icon: const Icon(Icons.stars),
                  label: const Text('Surpreso'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
