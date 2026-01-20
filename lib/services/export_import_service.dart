import 'dart:convert';

import '../models/recette.dart';
import 'recette_service.dart';

class ExportImportService {
  static String exportRecettesAsJson() {
    final service = RecetteService();
    final recettes = service.getAllRecettes();
    final jsonList = recettes.map((r) => r.toMap()).toList();
    return jsonEncode(jsonList);
  }

  static List<Recette> importRecettesFromJson(String jsonString) {
    try {
      final jsonData = jsonDecode(jsonString) as List<dynamic>;
      final recettes = jsonData
          .map((item) => Recette.fromMap(item as Map<String, dynamic>))
          .toList();
      return recettes;
    } catch (e) {
      throw Exception('Erreur lors de l\'import: $e');
    }
  }

  static String exportRecetteAsJson(Recette recette) {
    return jsonEncode(recette.toMap());
  }

  static Recette importRecetteFromJson(String jsonString) {
    try {
      final jsonData = jsonDecode(jsonString) as Map<String, dynamic>;
      return Recette.fromMap(jsonData);
    } catch (e) {
      throw Exception('Erreur lors de l\'import: $e');
    }
  }

  static Map<String, dynamic> exportRecetteAsMap(Recette recette) {
    return recette.toMap();
  }

  static String generateRecetteReport(Recette recette) {
    final buffer = StringBuffer();
    
    buffer.writeln('═' * 50);
    buffer.writeln('RECETTE: ${recette.nom}');
    buffer.writeln('═' * 50);
    buffer.writeln();
    
    buffer.writeln('CATÉGORIE: ${recette.categorie}');
    buffer.writeln('DESCRIPTION: ${recette.description}');
    buffer.writeln();
    
    buffer.writeln('TEMPS TOTAL:');
    buffer.writeln('  • Préparation: ${recette.tempsPreparation} minutes');
    buffer.writeln('  • Cuisson: ${recette.tempsCuisson} minutes');
    buffer.writeln('  • Total: ${recette.tempsPreparation + recette.tempsCuisson} minutes');
    buffer.writeln('  • Portions: ${recette.portions}');
    buffer.writeln();
    
    buffer.writeln('INGRÉDIENTS:');
    for (var i = 0; i < recette.ingredients.length; i++) {
      final ing = recette.ingredients[i];
      buffer.writeln('  ${i + 1}. ${ing.nom} - ${ing.quantite} ${ing.unite}');
    }
    buffer.writeln();
    
    buffer.writeln('ÉTAPES DE CUISSON:');
    for (var i = 0; i < recette.etapesCuisson.length; i++) {
      final etape = recette.etapesCuisson[i];
      buffer.writeln('ÉTAPE ${i + 1}: ${etape.titre}');
      buffer.writeln('  Durée: ${etape.dureeMinutes} minutes');
      buffer.writeln('  Instruction: ${etape.description}');
      buffer.writeln();
    }
    
    buffer.writeln('═' * 50);
    
    return buffer.toString();
  }
}
