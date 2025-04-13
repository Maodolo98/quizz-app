
// lib/data/quiz_data.dart
import '../models/category.dart';
import '../models/question.dart';

final List<Category> quizCategories = [
  Category(
    'Histoire',
    'assets/histoire.jpeg',
    [
      Question('La Seconde Guerre mondiale a commencé en 1939.', true),
      Question('Napoléon Bonaparte était d\'origine italienne.', true),
      Question('La Grande Muraille de Chine est visible depuis l\'espace.', false),
      Question('Les pyramides d\'Égypte ont été construites par des esclaves.', false),
      Question('L\'Empire romain est tombé au 5ème siècle après J.-C.', true),
      Question('La Révolution française a eu lieu au 18ème siècle.', true),
      Question('Christophe Colomb a découvert l\'Amérique en 1492.', true),
      Question('Le Titanic a coulé en 1912.', true),
      Question('Albert Einstein a développé la théorie de la relativité au 20ème siècle.', true),
      Question('Les Vikings ont découvert l\'Amérique avant Christophe Colomb.', true),
    ],
  ),
  Category(
    'Culture',
    'assets/culture.jpeg',
    [
      Question('La Joconde a été peinte par Léonard de Vinci.', true),
      Question('Le Taj Mahal se trouve en Chine.', false),
      Question('William Shakespeare a écrit "Roméo et Juliette".', true),
      Question('Le flamenco est une danse traditionnelle d\'Italie.', false),
      Question('Le sushi est originaire du Japon.', true),
      Question('Vincent van Gogh s\'est coupé l\'oreille.', true),
      Question('Pablo Picasso est connu pour être un des fondateurs du cubisme.', true),
      Question('La statue de la Liberté a été offerte par l\'Allemagne aux États-Unis.', false),
      Question('Le Louvre est le plus grand musée d\'art au monde.', true),
      Question('Mozart est mort avant ses 40 ans.', true),
    ],
  ),
  Category(
    'Mathématiques',
    'assets/mathematic.jpeg',
    [
      Question('2 + 2 = 5.', false),
      Question('La racine carrée de 64 est 8.', true),
      Question('Pi est un nombre rationnel.', false),
      Question('Un triangle équilatéral a tous ses côtés égaux.', true),
      Question('Un nombre premier est divisible uniquement par 1 et par lui-même.', true),
      Question('La somme des angles d\'un triangle est toujours 180 degrés.', true),
      Question('0 est un nombre entier naturel.', false),
      Question('Dans un cercle, le rapport entre la circonférence et le diamètre est égal à π.', true),
      Question('Le théorème de Pythagore s\'applique à tous les triangles.', false),
      Question('La médiane de 4, 5 et 6 est 5.', true),
    ],
  ),
  Category(
    'Géographie',
    'assets/geography.jpeg',
    [
      Question('Le Nil est le plus long fleuve du monde.', true),
      Question('Tokyo est la capitale du Japon.', true),
      Question('L\'Australie est plus grande que le Brésil en superficie.', false),
      Question('Le Mont Everest est le plus haut sommet du monde.', true),
      Question('La Russie partage une frontière avec la Chine.', true),
      Question('L\'océan Pacifique est le plus grand océan du monde.', true),
      Question('Paris est située sur la Seine.', true),
      Question('Le Sahara est le plus grand désert chaud du monde.', true),
      Question('La mer Morte est le point le plus bas du monde.', true),
      Question('Le Canada a 10 provinces et 3 territoires.', true),
    ],
  ),
  Category(
    'Sciences',
    'assets/science.jpeg',
    
    [
      Question('L\'eau bout à 100 degrés Celsius au niveau de la mer.', true),
      Question('Les humains utilisent seulement 10% de leur cerveau.', false),
      Question('La lumière voyage plus vite que le son.', true),
      Question('Les dauphins sont des poissons.', false),
      Question('L\'ADN est l\'abréviation d\'acide désoxyribonucléique.', true),
      Question('Le corps humain contient plus de bactéries que de cellules humaines.', true),
      Question('Tous les atomes contiennent des neutrons.', false),
      Question('Le mercure est le seul métal liquide à température ambiante.', false),
      Question('La photosynthèse convertit le dioxyde de carbone en oxygène.', true),
      Question('Les araignées sont des insectes.', false),
    ],
  ),
];