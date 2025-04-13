// models/category.dart
import 'question.dart';

// Modèle représentant une catégorie de quiz
class Category {
  String name;                // Nom de la catégorie (ex: Histoire)
  String imageUrl;            // URL ou chemin local de l'image associée
  List<Question> questions;   // Liste des questions associées à cette catégorie

  Category(this.name, this.imageUrl, this.questions);
} 
