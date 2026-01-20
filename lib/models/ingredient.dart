class Ingredient {
  final String nom;
  final String quantite;
  final String unite;

  Ingredient({
    required this.nom,
    required this.quantite,
    required this.unite,
  });

  Map<String, dynamic> toMap() {
    return {
      'nom': nom,
      'quantite': quantite,
      'unite': unite,
    };
  }

  factory Ingredient.fromMap(Map<String, dynamic> map) {
    return Ingredient(
      nom: map['nom'] as String,
      quantite: map['quantite'] as String,
      unite: map['unite'] as String,
    );
  }
}
