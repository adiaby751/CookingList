import 'ingredient.dart';
import 'etape_cuisson.dart';

class Recette {
  final String id;
  final String nom;
  final String description;
  final String categorie;
  final List<Ingredient> ingredients;
  final List<EtapeCuisson> etapesCuisson;
  final int tempsPreparation; // en minutes
  final int tempsCuisson; // en minutes
  final int portions;
  final String imageUrl;

  Recette({
    required this.id,
    required this.nom,
    required this.description,
    required this.categorie,
    required this.ingredients,
    required this.etapesCuisson,
    required this.tempsPreparation,
    required this.tempsCuisson,
    required this.portions,
    required this.imageUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nom': nom,
      'description': description,
      'categorie': categorie,
      'ingredients': ingredients.map((i) => i.toMap()).toList(),
      'etapesCuisson': etapesCuisson.map((e) => e.toMap()).toList(),
      'tempsPreparation': tempsPreparation,
      'tempsCuisson': tempsCuisson,
      'portions': portions,
      'imageUrl': imageUrl,
    };
  }

  factory Recette.fromMap(Map<String, dynamic> map) {
    return Recette(
      id: map['id'] as String,
      nom: map['nom'] as String,
      description: map['description'] as String,
      categorie: map['categorie'] as String,
      ingredients: List<Ingredient>.from(
        (map['ingredients'] as List<dynamic>)
            .map((x) => Ingredient.fromMap(x as Map<String, dynamic>)),
      ),
      etapesCuisson: List<EtapeCuisson>.from(
        (map['etapesCuisson'] as List<dynamic>)
            .map((x) => EtapeCuisson.fromMap(x as Map<String, dynamic>)),
      ),
      tempsPreparation: map['tempsPreparation'] as int,
      tempsCuisson: map['tempsCuisson'] as int,
      portions: map['portions'] as int,
      imageUrl: map['imageUrl'] as String,
    );
  }

  // Copie avec modifications
  Recette copyWith({
    String? id,
    String? nom,
    String? description,
    String? categorie,
    List<Ingredient>? ingredients,
    List<EtapeCuisson>? etapesCuisson,
    int? tempsPreparation,
    int? tempsCuisson,
    int? portions,
    String? imageUrl,
  }) {
    return Recette(
      id: id ?? this.id,
      nom: nom ?? this.nom,
      description: description ?? this.description,
      categorie: categorie ?? this.categorie,
      ingredients: ingredients ?? this.ingredients,
      etapesCuisson: etapesCuisson ?? this.etapesCuisson,
      tempsPreparation: tempsPreparation ?? this.tempsPreparation,
      tempsCuisson: tempsCuisson ?? this.tempsCuisson,
      portions: portions ?? this.portions,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
