// lib/screens/detailed_view_screen.dart
import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/question.dart';
import 'score_screen.dart';

class DetailedViewScreen extends StatefulWidget {
  final Category category;

  const DetailedViewScreen({super.key, required this.category});

  @override
  State<DetailedViewScreen> createState() => _DetailedViewScreenState();
}

class _DetailedViewScreenState extends State<DetailedViewScreen> {
  int currentQuestionIndex = 0;
  int correctAnswers = 0;
  bool? selectedAnswer;
  bool questionAnswered = false;
  String? feedbackMessage;
  Color? feedbackColor;

  @override
  Widget build(BuildContext context) {
    final Question currentQuestion =
        widget.category.questions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(title: Text(widget.category.name), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Progress indicator
            LinearProgressIndicator(
              value:
                  (currentQuestionIndex + 1) / widget.category.questions.length,
              backgroundColor: Colors.grey[300],
              color: Colors.blue,
            ),
            const SizedBox(height: 10),
            Text(
              'Question ${currentQuestionIndex + 1}/${widget.category.questions.length}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            // Category image
            // Remplacez la section de l'image de la catégorie
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: AssetImage(widget.category.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 30),
            // Question text
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  currentQuestion.question,
                  style: const TextStyle(fontSize: 22),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            // Feedback message
            if (questionAnswered)
              Container(
                margin: const EdgeInsets.symmetric(vertical: 16.0),
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: feedbackColor?.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(
                    color: feedbackColor ?? Colors.transparent,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      feedbackColor == Colors.green
                          ? Icons.check_circle
                          : Icons.cancel,
                      color: feedbackColor,
                      size: 24,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        feedbackMessage ?? "",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: feedbackColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            const Spacer(),

            // True/False buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      backgroundColor:
                          questionAnswered
                              ? (currentQuestion.answer == true
                                  ? Colors.green
                                  : selectedAnswer == true
                                  ? Colors.red
                                  : null)
                              : null,
                    ),
                    onPressed:
                        questionAnswered
                            ? null
                            : () {
                              setState(() {
                                selectedAnswer = true;
                                questionAnswered = true;

                                if (currentQuestion.answer == true) {
                                  correctAnswers++;
                                  feedbackMessage =
                                      "Correct ! La réponse est bien VRAI.";
                                  feedbackColor = Colors.green;
                                } else {
                                  feedbackMessage =
                                      "Incorrect. La bonne réponse était FAUX.";
                                  feedbackColor = Colors.red;
                                }
                              });

                              // Wait before moving to the next question
                              Future.delayed(const Duration(seconds: 2), () {
                                _moveToNextQuestion();
                              });
                            },
                    child: const Text('VRAI', style: TextStyle(fontSize: 20)),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      backgroundColor:
                          questionAnswered
                              ? (currentQuestion.answer == false
                                  ? Colors.green
                                  : selectedAnswer == false
                                  ? Colors.red
                                  : null)
                              : null,
                    ),
                    onPressed:
                        questionAnswered
                            ? null
                            : () {
                              setState(() {
                                selectedAnswer = false;
                                questionAnswered = true;

                                if (currentQuestion.answer == false) {
                                  correctAnswers++;
                                  feedbackMessage =
                                      "Correct ! La réponse est bien FAUX.";
                                  feedbackColor = Colors.green;
                                } else {
                                  feedbackMessage =
                                      "Incorrect. La bonne réponse était VRAI.";
                                  feedbackColor = Colors.red;
                                }
                              });

                              // Wait before moving to the next question
                              Future.delayed(const Duration(seconds: 2), () {
                                _moveToNextQuestion();
                              });
                            },
                    child: const Text('FAUX', style: TextStyle(fontSize: 20)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _moveToNextQuestion() {
    if (currentQuestionIndex < widget.category.questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        questionAnswered = false;
        selectedAnswer = null;
        feedbackMessage = null;
        feedbackColor = null;
      });
    } else {
      // Quiz finished, navigate to score screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder:
              (context) => ScoreScreen(
                categoryName: widget.category.name,
                correctAnswers: correctAnswers,
                totalQuestions: widget.category.questions.length,
              ),
        ),
      );
    }
  }
}
