import '../models/recette.dart';

class RecetteService {
  static final RecetteService _instance = RecetteService._internal();

  factory RecetteService() {
    return _instance;
  }

  RecetteService._internal();

  final List<Recette> _recettes = [];

  // Initialiser les recettes
  void init(List<Recette> recettes) {
    _recettes.clear();
    _recettes.addAll(recettes);
  }

  // Récupérer toutes les recettes
  List<Recette> getAllRecettes() {
    return List.from(_recettes);
  }

  // Récupérer les recettes par catégorie
  List<Recette> getRecettesByCategorie(String categorie) {
    return _recettes.where((r) => r.categorie == categorie).toList();
  }

  // Ajouter une recette
  void addRecette(Recette recette) {
    _recettes.add(recette);
  }

  // Mettre à jour une recette
  void updateRecette(Recette recette) {
    final index = _recettes.indexWhere((r) => r.id == recette.id);
    if (index != -1) {
      _recettes[index] = recette;
    }
  }

  // Supprimer une recette
  void deleteRecette(String id) {
    _recettes.removeWhere((r) => r.id == id);
  }

  // Récupérer une recette par ID
  Recette? getRecetteById(String id) {
    try {
      return _recettes.firstWhere((r) => r.id == id);
    } catch (e) {
      return null;
    }
  }

  // Rechercher des recettes
  List<Recette> searchRecettes(String query) {
    final q = query.toLowerCase();
    return _recettes
        .where((r) =>
            r.nom.toLowerCase().contains(q) ||
            r.description.toLowerCase().contains(q))
        .toList();
  }
}
