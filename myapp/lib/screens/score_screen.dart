
// lib/screens/score_screen.dart
import 'package:flutter/material.dart';

class ScoreScreen extends StatelessWidget {
  final String categoryName;
  final int correctAnswers;
  final int totalQuestions;

  const ScoreScreen({
    super.key,
    required this.categoryName,
    required this.correctAnswers,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    final double percentage = (correctAnswers / totalQuestions) * 100;
    
    String message;
    Color messageColor;
    
    if (percentage >= 80) {
      message = 'Excellent !';
      messageColor = Colors.green;
    } else if (percentage >= 60) {
      message = 'Bien joué !';
      messageColor = Colors.blue;
    } else if (percentage >= 40) {
      message = 'Pas mal !';
      messageColor = Colors.orange;
    } else {
      message = 'Essayez encore !';
      messageColor = Colors.red;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Résultats'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                message,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: messageColor,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Catégorie: $categoryName',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 200,
                    height: 200,
                    child: CircularProgressIndicator(
                      value: correctAnswers / totalQuestions,
                      backgroundColor: Colors.grey[300],
                      strokeWidth: 15,
                      color: messageColor,
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        '$correctAnswers/$totalQuestions',
                        style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${percentage.toStringAsFixed(0)}%',
                        style: const TextStyle(fontSize: 24),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  icon: const Icon(Icons.home),
                  label: const Text('Retour à l\'accueil', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}