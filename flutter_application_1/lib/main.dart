import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey[200],
        body: Center(
          child: CitationCard(),
        ),
      ),
    );
  }
}

class CitationCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      constraints: const BoxConstraints(minHeight: 200),
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        // Correction: Alpha à 255 pour une couleur visible
        color: const Color.fromARGB(255, 240, 236, 228),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 1. La citation centrée
          const Align(
            alignment: Alignment.center,
            child: Text(
              "La vie est un mystère qu'il faut vivre, et non un problème à résoudre.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: Colors.black87,
                fontStyle: FontStyle.italic,
                height: 1.5,
              ),
            ),
          ),
          
          // 2. Spacer pour pousser l'auteur vers le bas
          const Spacer(),
          
          // 3. L'auteur en bas à droite
          Align(
            alignment: Alignment.bottomRight,
            child: Text(
              "— Gandhi",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}