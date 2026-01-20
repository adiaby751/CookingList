class EtapeCuisson {
  final String titre;
  final String description;
  final int dureeMinutes;

  EtapeCuisson({
    required this.titre,
    required this.description,
    required this.dureeMinutes,
  });

  Map<String, dynamic> toMap() {
    return {
      'titre': titre,
      'description': description,
      'dureeMinutes': dureeMinutes,
    };
  }

  factory EtapeCuisson.fromMap(Map<String, dynamic> map) {
    return EtapeCuisson(
      titre: map['titre'] as String,
      description: map['description'] as String,
      dureeMinutes: map['dureeMinutes'] as int,
    );
  }
}
