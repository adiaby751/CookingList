import 'package:uuid/uuid.dart';
import '../models/recette.dart';
import '../models/ingredient.dart';
import '../models/etape_cuisson.dart';
import '../services/recette_service.dart';

class RecetteSeeder {
  static Future<void> seed() async {
    const uuid = Uuid();
    final recettes = <Recette>[];

    // ===== DESSERTS (20 recettes) =====
    
    // 1. Gâteau au Chocolat
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Gâteau au Chocolat Luxe',
      description: 'Un moelleux au chocolat noir intense avec glaçage brillant',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Chocolat noir', quantite: '200', unite: 'g'),
        Ingredient(nom: 'Beurre', quantite: '150', unite: 'g'),
        Ingredient(nom: 'Œufs', quantite: '4', unite: 'pièces'),
        Ingredient(nom: 'Sucre', quantite: '150', unite: 'g'),
        Ingredient(nom: 'Farine', quantite: '100', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Fondre le chocolat', description: 'Au bain-marie', dureeMinutes: 10),
        EtapeCuisson(titre: 'Préparer la pâte', description: 'Mélanger les ingrédients', dureeMinutes: 15),
        EtapeCuisson(titre: 'Cuire', description: 'À 180°C', dureeMinutes: 30),
      ],
      tempsPreparation: 20,
      tempsCuisson: 30,
      portions: 8,
      imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=400',
    ));

    // 2. Fraisier
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Fraisier Gourmand',
      description: 'Gâteau aux fraises avec crème mousseline et génoise',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Fraises', quantite: '500', unite: 'g'),
        Ingredient(nom: 'Génoise', quantite: '1', unite: 'pièce'),
        Ingredient(nom: 'Crème mousseline', quantite: '400', unite: 'ml'),
        Ingredient(nom: 'Sucre glace', quantite: '100', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Préparer la génoise', description: 'Cuire 25 min', dureeMinutes: 25),
        EtapeCuisson(titre: 'Préparer la crème', description: 'Crème mousseline', dureeMinutes: 20),
        EtapeCuisson(titre: 'Assembler', description: 'Fraises et crème', dureeMinutes: 15),
      ],
      tempsPreparation: 30,
      tempsCuisson: 25,
      portions: 8,
      imageUrl: 'https://images.unsplash.com/photo-1571115764595-644a1f56b24c?w=400',
    ));

    // 3. Éclair au Café
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Éclair au Café',
      description: 'Éclair croustillant garni de crème au café et glaçage brillant',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Pâte à choux', quantite: '300', unite: 'g'),
        Ingredient(nom: 'Café soluble', quantite: '2', unite: 'c.à.s'),
        Ingredient(nom: 'Crème pâtissière', quantite: '400', unite: 'ml'),
        Ingredient(nom: 'Glaçage', quantite: '150', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Préparer la pâte à choux', description: 'Cuire 35 min', dureeMinutes: 35),
        EtapeCuisson(titre: 'Préparer la crème', description: 'Crème pâtissière café', dureeMinutes: 20),
        EtapeCuisson(titre: 'Garnir et glaçer', description: 'Assembler les éclairs', dureeMinutes: 10),
      ],
      tempsPreparation: 40,
      tempsCuisson: 35,
      portions: 12,
      imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=400',
    ));

    // 4. Mille-feuille
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Mille-feuille Classique',
      description: 'Feuilletage croustillant avec crème pâtissière et sucre glace',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Pâte feuilletée', quantite: '400', unite: 'g'),
        Ingredient(nom: 'Crème pâtissière', quantite: '500', unite: 'ml'),
        Ingredient(nom: 'Sucre glace', quantite: '100', unite: 'g'),
        Ingredient(nom: 'Chocolat', quantite: '50', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Cuire la pâte', description: 'À 200°C', dureeMinutes: 20),
        EtapeCuisson(titre: 'Préparer la crème', description: 'Crème pâtissière', dureeMinutes: 15),
        EtapeCuisson(titre: 'Assembler', description: 'Couches alternées', dureeMinutes: 10),
      ],
      tempsPreparation: 15,
      tempsCuisson: 20,
      portions: 6,
      imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=400',
    ));

    // 5. Pavlova
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Pavlova aux Fruits Rouges',
      description: 'Meringue légère garnie de crème et fruits rouges',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Blancs d\'œufs', quantite: '4', unite: 'pièces'),
        Ingredient(nom: 'Sucre', quantite: '200', unite: 'g'),
        Ingredient(nom: 'Vinaigre blanc', quantite: '1', unite: 'c.à.s'),
        Ingredient(nom: 'Maïzena', quantite: '1', unite: 'c.à.s'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Battre les blancs', description: 'Blanc d\'œuf', dureeMinutes: 10),
        EtapeCuisson(titre: 'Cuire la meringue', description: 'À 120°C', dureeMinutes: 90),
        EtapeCuisson(titre: 'Garnir', description: 'Crème et fruits', dureeMinutes: 15),
      ],
      tempsPreparation: 20,
      tempsCuisson: 90,
      portions: 6,
      imageUrl: 'https://images.unsplash.com/photo-1599599810694-a5d2af21e452?w=400',
    ));

    // 6. Tarte Tatin
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Tarte Tatin',
      description: 'Pommes caramélisées sous une pâte brisée dorée',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Pommes', quantite: '8', unite: 'pièces'),
        Ingredient(nom: 'Sucre', quantite: '150', unite: 'g'),
        Ingredient(nom: 'Beurre', quantite: '100', unite: 'g'),
        Ingredient(nom: 'Pâte brisée', quantite: '300', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Caraméliser les pommes', description: 'Dans le moule', dureeMinutes: 20),
        EtapeCuisson(titre: 'Ajouter la pâte', description: 'Bien étalée', dureeMinutes: 5),
        EtapeCuisson(titre: 'Cuire', description: 'À 180°C', dureeMinutes: 30),
      ],
      tempsPreparation: 20,
      tempsCuisson: 30,
      portions: 8,
      imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=400',
    ));

    // 7. Clafoutis aux Cerises
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Clafoutis aux Cerises',
      description: 'Pâte légère avec cerises fraîches, simple et savoureuse',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Cerises', quantite: '400', unite: 'g'),
        Ingredient(nom: 'Œufs', quantite: '3', unite: 'pièces'),
        Ingredient(nom: 'Lait', quantite: '250', unite: 'ml'),
        Ingredient(nom: 'Farine', quantite: '100', unite: 'g'),
        Ingredient(nom: 'Sucre', quantite: '100', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Mélanger la pâte', description: 'Œufs, lait, farine', dureeMinutes: 10),
        EtapeCuisson(titre: 'Verser les cerises', description: 'Dans le moule beurré', dureeMinutes: 5),
        EtapeCuisson(titre: 'Cuire', description: 'À 180°C', dureeMinutes: 40),
      ],
      tempsPreparation: 15,
      tempsCuisson: 40,
      portions: 6,
      imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=400',
    ));

    // 8. Crème Brûlée
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Crème Brûlée',
      description: 'Crème anglaise vanillée avec croûte de sucre caramélisée',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Crème fraîche', quantite: '500', unite: 'ml'),
        Ingredient(nom: 'Jaunes d\'œufs', quantite: '5', unite: 'pièces'),
        Ingredient(nom: 'Sucre', quantite: '150', unite: 'g'),
        Ingredient(nom: 'Vanille', quantite: '1', unite: 'gousse'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Chauffer la crème', description: 'Avec la vanille', dureeMinutes: 10),
        EtapeCuisson(titre: 'Tempérer les jaunes', description: 'Mélange crème/jaunes', dureeMinutes: 10),
        EtapeCuisson(titre: 'Cuire au bain-marie', description: 'À 160°C', dureeMinutes: 30),
      ],
      tempsPreparation: 20,
      tempsCuisson: 30,
      portions: 4,
      imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=400',
    ));

    // 9. Brownie
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Brownie Gourmand',
      description: 'Chocolat fondant avec texture dense et moist',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Chocolat noir', quantite: '150', unite: 'g'),
        Ingredient(nom: 'Beurre', quantite: '100', unite: 'g'),
        Ingredient(nom: 'Œufs', quantite: '2', unite: 'pièces'),
        Ingredient(nom: 'Sucre', quantite: '100', unite: 'g'),
        Ingredient(nom: 'Farine', quantite: '75', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Fondre le chocolat', description: 'Au bain-marie', dureeMinutes: 10),
        EtapeCuisson(titre: 'Mélanger', description: 'Tous les ingrédients', dureeMinutes: 10),
        EtapeCuisson(titre: 'Cuire', description: 'À 180°C', dureeMinutes: 25),
      ],
      tempsPreparation: 15,
      tempsCuisson: 25,
      portions: 9,
      imageUrl: 'https://images.unsplash.com/photo-1607623814075-e51df1bdc82f?w=400',
    ));

    // 10. Macaron
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Macaron Français',
      description: 'Petite pâtisserie délicate avec glaçage brillant',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Poudre d\'amande', quantite: '100', unite: 'g'),
        Ingredient(nom: 'Sucre glace', quantite: '100', unite: 'g'),
        Ingredient(nom: 'Blancs d\'œufs', quantite: '3', unite: 'pièces'),
        Ingredient(nom: 'Sucre', quantite: '30', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Battre les blancs', description: 'En neige ferme', dureeMinutes: 10),
        EtapeCuisson(titre: 'Mélanger', description: 'Poudre d\'amande et sucre glace', dureeMinutes: 5),
        EtapeCuisson(titre: 'Cuire', description: 'À 150°C', dureeMinutes: 15),
      ],
      tempsPreparation: 30,
      tempsCuisson: 15,
      portions: 24,
      imageUrl: 'https://images.unsplash.com/photo-1599599810694-a5d2af21e452?w=400',
    ));

    // 11. Tiramisu
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Tiramisu Traditionnel',
      description: 'Dessert sans cuisson avec mascarpone et café',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Mascarpone', quantite: '500', unite: 'g'),
        Ingredient(nom: 'Jaunes d\'œufs', quantite: '4', unite: 'pièces'),
        Ingredient(nom: 'Sucre', quantite: '100', unite: 'g'),
        Ingredient(nom: 'Café fort', quantite: '200', unite: 'ml'),
        Ingredient(nom: 'Biscuits à la cuillère', quantite: '200', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Mélanger mascarpone et jaunes', description: 'Avec sucre', dureeMinutes: 15),
        EtapeCuisson(titre: 'Tremper les biscuits', description: 'Dans le café', dureeMinutes: 5),
        EtapeCuisson(titre: 'Assembler', description: 'Alternances', dureeMinutes: 10),
      ],
      tempsPreparation: 30,
      tempsCuisson: 0,
      portions: 8,
      imageUrl: 'https://images.unsplash.com/photo-1571115764595-644a1f56b24c?w=400',
    ));

    // 12. Profiterole
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Profiterole au Chocolat',
      description: 'Petits choux remplis de glace vanille et sauce chocolat',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Pâte à choux', quantite: '250', unite: 'g'),
        Ingredient(nom: 'Glace vanille', quantite: '500', unite: 'ml'),
        Ingredient(nom: 'Sauce chocolat', quantite: '200', unite: 'ml'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Préparer pâte à choux', description: 'Cuire', dureeMinutes: 30),
        EtapeCuisson(titre: 'Remplir de glace', description: 'Choux refroidis', dureeMinutes: 10),
        EtapeCuisson(titre: 'Napper de chocolat', description: 'Sauce chaude', dureeMinutes: 5),
      ],
      tempsPreparation: 25,
      tempsCuisson: 30,
      portions: 8,
      imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=400',
    ));

    // 13. Muffin au Chocolat
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Muffin au Chocolat',
      description: 'Petit gâteau moelleux avec pépites de chocolat',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Farine', quantite: '250', unite: 'g'),
        Ingredient(nom: 'Sucre', quantite: '150', unite: 'g'),
        Ingredient(nom: 'Œufs', quantite: '2', unite: 'pièces'),
        Ingredient(nom: 'Beurre', quantite: '100', unite: 'g'),
        Ingredient(nom: 'Pépites de chocolat', quantite: '150', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Mélanger ingredients', description: 'Bien homogène', dureeMinutes: 10),
        EtapeCuisson(titre: 'Ajouter pépites', description: 'En dernier', dureeMinutes: 2),
        EtapeCuisson(titre: 'Cuire', description: 'À 190°C', dureeMinutes: 20),
      ],
      tempsPreparation: 15,
      tempsCuisson: 20,
      portions: 12,
      imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=400',
    ));

    // 14. Panna Cotta
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Panna Cotta',
      description: 'Crème italienne légère avec coulis de fruits rouges',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Crème fraîche', quantite: '500', unite: 'ml'),
        Ingredient(nom: 'Sucre', quantite: '80', unite: 'g'),
        Ingredient(nom: 'Gélatine', quantite: '5', unite: 'feuilles'),
        Ingredient(nom: 'Vanille', quantite: '1', unite: 'gousse'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Chauffer la crème', description: 'Sans bouillir', dureeMinutes: 10),
        EtapeCuisson(titre: 'Ajouter la gélatine', description: 'Bien dissoudre', dureeMinutes: 5),
        EtapeCuisson(titre: 'Refroidir', description: 'Au réfrigérateur', dureeMinutes: 240),
      ],
      tempsPreparation: 20,
      tempsCuisson: 0,
      portions: 4,
      imageUrl: 'https://images.unsplash.com/photo-1599599810694-a5d2af21e452?w=400',
    ));

    // 15. Choux à la Crème
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Choux à la Crème',
      description: 'Petits choux remplis de crème pâtissière',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Pâte à choux', quantite: '200', unite: 'g'),
        Ingredient(nom: 'Crème pâtissière', quantite: '300', unite: 'ml'),
        Ingredient(nom: 'Sucre glace', quantite: '50', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Cuire les choux', description: 'À 200°C', dureeMinutes: 30),
        EtapeCuisson(titre: 'Préparer la crème', description: 'Crème pâtissière', dureeMinutes: 15),
        EtapeCuisson(titre: 'Garnir', description: 'Et sucrer', dureeMinutes: 10),
      ],
      tempsPreparation: 20,
      tempsCuisson: 30,
      portions: 12,
      imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=400',
    ));

    // 16. Fondant au Chocolat
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Fondant au Chocolat',
      description: 'Petit gâteau chaud avec cœur coulant',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Chocolat noir', quantite: '100', unite: 'g'),
        Ingredient(nom: 'Beurre', quantite: '80', unite: 'g'),
        Ingredient(nom: 'Œufs', quantite: '2', unite: 'pièces'),
        Ingredient(nom: 'Sucre', quantite: '50', unite: 'g'),
        Ingredient(nom: 'Farine', quantite: '30', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Fondre le chocolat', description: 'Au bain-marie', dureeMinutes: 8),
        EtapeCuisson(titre: 'Battre les œufs', description: 'Avec sucre', dureeMinutes: 5),
        EtapeCuisson(titre: 'Cuire', description: 'À 200°C, 12 min', dureeMinutes: 12),
      ],
      tempsPreparation: 15,
      tempsCuisson: 12,
      portions: 4,
      imageUrl: 'https://images.unsplash.com/photo-1607623814075-e51df1bdc82f?w=400',
    ));

    // 17. Tarte aux Fraises
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Tarte aux Fraises',
      description: 'Fond de pâte sucrée avec crème diplomate et fraises',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Pâte sucrée', quantite: '300', unite: 'g'),
        Ingredient(nom: 'Crème diplomate', quantite: '300', unite: 'ml'),
        Ingredient(nom: 'Fraises', quantite: '500', unite: 'g'),
        Ingredient(nom: 'Glaçage neutre', quantite: '100', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Cuire la pâte', description: 'À 180°C', dureeMinutes: 20),
        EtapeCuisson(titre: 'Préparer la crème', description: 'Crème diplomate', dureeMinutes: 15),
        EtapeCuisson(titre: 'Assembler', description: 'Fraises et glaçage', dureeMinutes: 10),
      ],
      tempsPreparation: 20,
      tempsCuisson: 20,
      portions: 8,
      imageUrl: 'https://images.unsplash.com/photo-1571115764595-644a1f56b24c?w=400',
    ));

    // 18. Cake aux Fruits
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Cake aux Fruits Secs',
      description: 'Gâteau tendre avec fruits secs et épices',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Farine', quantite: '250', unite: 'g'),
        Ingredient(nom: 'Beurre', quantite: '150', unite: 'g'),
        Ingredient(nom: 'Œufs', quantite: '3', unite: 'pièces'),
        Ingredient(nom: 'Fruits secs', quantite: '200', unite: 'g'),
        Ingredient(nom: 'Sucre', quantite: '150', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Préparer pâte', description: 'Mélanger ingrédients', dureeMinutes: 15),
        EtapeCuisson(titre: 'Ajouter fruits', description: 'À la fin', dureeMinutes: 5),
        EtapeCuisson(titre: 'Cuire', description: 'À 180°C', dureeMinutes: 50),
      ],
      tempsPreparation: 20,
      tempsCuisson: 50,
      portions: 10,
      imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=400',
    ));

    // 19. Sablé Breton
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Sablé Breton',
      description: 'Biscuit riche au beurre, croustillant et fondant',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Farine', quantite: '250', unite: 'g'),
        Ingredient(nom: 'Beurre', quantite: '150', unite: 'g'),
        Ingredient(nom: 'Œuf', quantite: '1', unite: 'pièce'),
        Ingredient(nom: 'Sucre', quantite: '80', unite: 'g'),
        Ingredient(nom: 'Sel', quantite: '1', unite: 'pincée'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Préparer pâte', description: 'Beurre et sucre', dureeMinutes: 10),
        EtapeCuisson(titre: 'Refroidir', description: '30 min', dureeMinutes: 30),
        EtapeCuisson(titre: 'Cuire', description: 'À 160°C', dureeMinutes: 15),
      ],
      tempsPreparation: 15,
      tempsCuisson: 15,
      portions: 12,
      imageUrl: 'https://images.unsplash.com/photo-1585518419759-86e3d64f84ad?w=400',
    ));

    // 20. Génoise
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Génoise Classique',
      description: 'Gâteau léger et aéré, base parfaite pour gâteaux décorés',
      categorie: 'Dessert',
      ingredients: [
        Ingredient(nom: 'Œufs', quantite: '4', unite: 'pièces'),
        Ingredient(nom: 'Sucre', quantite: '150', unite: 'g'),
        Ingredient(nom: 'Farine', quantite: '120', unite: 'g'),
        Ingredient(nom: 'Beurre', quantite: '60', unite: 'g'),
        Ingredient(nom: 'Vanille', quantite: '1', unite: 'c.à.c'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Battre les œufs', description: 'Avec sucre', dureeMinutes: 10),
        EtapeCuisson(titre: 'Incorporer farine', description: 'Délicatement', dureeMinutes: 5),
        EtapeCuisson(titre: 'Cuire', description: 'À 180°C', dureeMinutes: 30),
      ],
      tempsPreparation: 20,
      tempsCuisson: 30,
      portions: 8,
      imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=400',
    ));

    // ===== AUTRES RECETTES (20 recettes) =====

    // 21. Pain de Mie
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Pain de Mie Maison',
      description: 'Pain blanc tendre et moelleux pour le petit-déjeuner',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Farine', quantite: '500', unite: 'g'),
        Ingredient(nom: 'Eau', quantite: '300', unite: 'ml'),
        Ingredient(nom: 'Levure', quantite: '5', unite: 'g'),
        Ingredient(nom: 'Sel', quantite: '10', unite: 'g'),
        Ingredient(nom: 'Sucre', quantite: '10', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Mélanger', description: 'Tous les ingrédients', dureeMinutes: 10),
        EtapeCuisson(titre: 'Pétrir', description: '10 minutes', dureeMinutes: 10),
        EtapeCuisson(titre: 'Cuire', description: 'À 200°C, 35 min', dureeMinutes: 35),
      ],
      tempsPreparation: 30,
      tempsCuisson: 35,
      portions: 1,
      imageUrl: 'https://images.unsplash.com/photo-1585521537684-0b4a80ae3b6f?w=400',
    ));

    // 22. Croissant
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Croissant Français',
      description: 'Viennoiserie feuilletée avec couches de beurre',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Farine', quantite: '300', unite: 'g'),
        Ingredient(nom: 'Beurre', quantite: '150', unite: 'g'),
        Ingredient(nom: 'Lait', quantite: '150', unite: 'ml'),
        Ingredient(nom: 'Levure', quantite: '3', unite: 'g'),
        Ingredient(nom: 'Sel', quantite: '5', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Préparer pâte', description: 'Repos 30 min', dureeMinutes: 30),
        EtapeCuisson(titre: 'Laminer', description: 'Beurre et plis', dureeMinutes: 45),
        EtapeCuisson(titre: 'Cuire', description: 'À 200°C, 20 min', dureeMinutes: 20),
      ],
      tempsPreparation: 60,
      tempsCuisson: 20,
      portions: 8,
      imageUrl: 'https://images.unsplash.com/photo-1585518419759-86e3d64f84ad?w=400',
    ));

    // 23. Tarte à la Tomate
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Tarte à la Tomate',
      description: 'Pâte brisée avec tomates, basilic et fromage',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Pâte brisée', quantite: '300', unite: 'g'),
        Ingredient(nom: 'Tomates', quantite: '600', unite: 'g'),
        Ingredient(nom: 'Mozzarella', quantite: '200', unite: 'g'),
        Ingredient(nom: 'Basilic', quantite: '20', unite: 'g'),
        Ingredient(nom: 'Ail', quantite: '2', unite: 'gousses'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Cuire pâte', description: 'À blanc', dureeMinutes: 15),
        EtapeCuisson(titre: 'Disposer tomates', description: 'Et fromage', dureeMinutes: 5),
        EtapeCuisson(titre: 'Cuire', description: 'À 180°C', dureeMinutes: 25),
      ],
      tempsPreparation: 15,
      tempsCuisson: 25,
      portions: 6,
      imageUrl: 'https://images.unsplash.com/photo-1604068549290-dea0e4a305ca?w=400',
    ));

    // 24. Quiche Lorraine
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Quiche Lorraine',
      description: 'Pâte brisée, crème et lardons fumés',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Pâte brisée', quantite: '300', unite: 'g'),
        Ingredient(nom: 'Œufs', quantite: '3', unite: 'pièces'),
        Ingredient(nom: 'Crème fraîche', quantite: '200', unite: 'ml'),
        Ingredient(nom: 'Lardons', quantite: '150', unite: 'g'),
        Ingredient(nom: 'Fromage', quantite: '100', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Cuire pâte', description: 'À blanc', dureeMinutes: 15),
        EtapeCuisson(titre: 'Préparer l\'appareil', description: 'Œufs et crème', dureeMinutes: 10),
        EtapeCuisson(titre: 'Cuire', description: 'À 180°C', dureeMinutes: 30),
      ],
      tempsPreparation: 20,
      tempsCuisson: 30,
      portions: 6,
      imageUrl: 'https://images.unsplash.com/photo-1604068549290-dea0e4a305ca?w=400',
    ));

    // 25. Pizza Margherita
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Pizza Margherita',
      description: 'Pâte levée, sauce tomate, mozzarella et basilic',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Farine', quantite: '500', unite: 'g'),
        Ingredient(nom: 'Levure', quantite: '7', unite: 'g'),
        Ingredient(nom: 'Sauce tomate', quantite: '200', unite: 'ml'),
        Ingredient(nom: 'Mozzarella', quantite: '250', unite: 'g'),
        Ingredient(nom: 'Basilic', quantite: '20', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Préparer pâte', description: 'Repos 1h', dureeMinutes: 60),
        EtapeCuisson(titre: 'Étaler', description: 'Sur plaque', dureeMinutes: 10),
        EtapeCuisson(titre: 'Cuire', description: 'À 220°C, 15 min', dureeMinutes: 15),
      ],
      tempsPreparation: 20,
      tempsCuisson: 15,
      portions: 4,
      imageUrl: 'https://images.unsplash.com/photo-1604068549290-dea0e4a305ca?w=400',
    ));

    // 26. Pâtes Carbonara
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Pâtes Carbonara',
      description: 'Pâtes crémeuses avec lardons et parmesan',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Pâtes', quantite: '400', unite: 'g'),
        Ingredient(nom: 'Lardons', quantite: '150', unite: 'g'),
        Ingredient(nom: 'Œufs', quantite: '3', unite: 'pièces'),
        Ingredient(nom: 'Parmesan', quantite: '100', unite: 'g'),
        Ingredient(nom: 'Poivre', quantite: '1', unite: 'c.à.c'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Cuire pâtes', description: 'Al dente', dureeMinutes: 10),
        EtapeCuisson(titre: 'Cuire lardons', description: 'Jusqu\'à croustillant', dureeMinutes: 5),
        EtapeCuisson(titre: 'Mélanger', description: 'Pâtes chauds et œufs', dureeMinutes: 2),
      ],
      tempsPreparation: 10,
      tempsCuisson: 10,
      portions: 4,
      imageUrl: 'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?w=400',
    ));

    // 27. Ratatouille
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Ratatouille Provençale',
      description: 'Ragout de légumes d\'été: aubergine, courgette, poivron',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Aubergines', quantite: '400', unite: 'g'),
        Ingredient(nom: 'Courgettes', quantite: '300', unite: 'g'),
        Ingredient(nom: 'Poivrons', quantite: '300', unite: 'g'),
        Ingredient(nom: 'Tomates', quantite: '400', unite: 'g'),
        Ingredient(nom: 'Oignon', quantite: '1', unite: 'pièce'),
        Ingredient(nom: 'Huile d\'olive', quantite: '50', unite: 'ml'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Découper légumes', description: 'En dés', dureeMinutes: 15),
        EtapeCuisson(titre: 'Faire revenir', description: 'À la poêle', dureeMinutes: 10),
        EtapeCuisson(titre: 'Mijoter', description: '30 minutes', dureeMinutes: 30),
      ],
      tempsPreparation: 20,
      tempsCuisson: 40,
      portions: 6,
      imageUrl: 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=400',
    ));

    // 28. Bouillabaisse
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Bouillabaisse',
      description: 'Soupe de poisson méditerranéenne avec safran',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Poissons mélangés', quantite: '800', unite: 'g'),
        Ingredient(nom: 'Moules', quantite: '500', unite: 'g'),
        Ingredient(nom: 'Tomates', quantite: '400', unite: 'g'),
        Ingredient(nom: 'Ail', quantite: '4', unite: 'gousses'),
        Ingredient(nom: 'Safran', quantite: '1', unite: 'pincée'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Préparer bouillon', description: 'Avec ail et tomates', dureeMinutes: 20),
        EtapeCuisson(titre: 'Ajouter poissons', description: 'Puis moules', dureeMinutes: 15),
        EtapeCuisson(titre: 'Cuire', description: '15 minutes', dureeMinutes: 15),
      ],
      tempsPreparation: 30,
      tempsCuisson: 50,
      portions: 6,
      imageUrl: 'https://images.unsplash.com/photo-1547521694-7921c3c046d9?w=400',
    ));

    // 29. Coq au Vin
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Coq au Vin',
      description: 'Poulet braisé au vin rouge avec champignons et lardons',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Poulet', quantite: '1200', unite: 'g'),
        Ingredient(nom: 'Vin rouge', quantite: '500', unite: 'ml'),
        Ingredient(nom: 'Lardons', quantite: '150', unite: 'g'),
        Ingredient(nom: 'Champignons', quantite: '250', unite: 'g'),
        Ingredient(nom: 'Oignon', quantite: '2', unite: 'pièces'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Saisir le poulet', description: 'À la poêle', dureeMinutes: 10),
        EtapeCuisson(titre: 'Ajouter vin', description: 'Et garnitures', dureeMinutes: 5),
        EtapeCuisson(titre: 'Braiser', description: 'Au four, 1h', dureeMinutes: 60),
      ],
      tempsPreparation: 25,
      tempsCuisson: 75,
      portions: 6,
      imageUrl: 'https://images.unsplash.com/photo-1598103442097-8b74394b95c6?w=400',
    ));

    // 30. Blanquette de Veau
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Blanquette de Veau',
      description: 'Veau en sauce blanche avec légumes et œuf',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Veau', quantite: '1000', unite: 'g'),
        Ingredient(nom: 'Oignons', quantite: '200', unite: 'g'),
        Ingredient(nom: 'Champignons', quantite: '250', unite: 'g'),
        Ingredient(nom: 'Crème fraîche', quantite: '200', unite: 'ml'),
        Ingredient(nom: 'Œuf jaune', quantite: '2', unite: 'pièces'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Blanchir le veau', description: 'À l\'eau bouillante', dureeMinutes: 10),
        EtapeCuisson(titre: 'Faire mijoter', description: 'Avec légumes', dureeMinutes: 45),
        EtapeCuisson(titre: 'Préparer sauce', description: 'Avec jaunes d\'œufs', dureeMinutes: 10),
      ],
      tempsPreparation: 25,
      tempsCuisson: 65,
      portions: 6,
      imageUrl: 'https://images.unsplash.com/photo-1598103442097-8b74394b95c6?w=400',
    ));

    // 31. Entrecôte Béarnaise
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Entrecôte Béarnaise',
      description: 'Viande grillée avec sauce béarnaise',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Entrecôte', quantite: '2', unite: 'pièces'),
        Ingredient(nom: 'Jaunes d\'œufs', quantite: '3', unite: 'pièces'),
        Ingredient(nom: 'Beurre', quantite: '200', unite: 'g'),
        Ingredient(nom: 'Estragon', quantite: '1', unite: 'c.à.s'),
        Ingredient(nom: 'Poivre', quantite: '1', unite: 'c.à.c'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Cuire les viandes', description: 'À la poêle', dureeMinutes: 12),
        EtapeCuisson(titre: 'Préparer béarnaise', description: 'Sauce chaude', dureeMinutes: 15),
        EtapeCuisson(titre: 'Servir', description: 'Avec sauce', dureeMinutes: 2),
      ],
      tempsPreparation: 10,
      tempsCuisson: 12,
      portions: 2,
      imageUrl: 'https://images.unsplash.com/photo-1432139555190-58524dae6a55?w=400',
    ));

    // 32. Moules Marinières
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Moules Marinières',
      description: 'Moules cuites au vin blanc avec échalotes',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Moules', quantite: '1500', unite: 'g'),
        Ingredient(nom: 'Vin blanc', quantite: '300', unite: 'ml'),
        Ingredient(nom: 'Échalotes', quantite: '3', unite: 'pièces'),
        Ingredient(nom: 'Persil', quantite: '20', unite: 'g'),
        Ingredient(nom: 'Beurre', quantite: '50', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Nettoyer moules', description: 'Bien brosser', dureeMinutes: 10),
        EtapeCuisson(titre: 'Cuire', description: 'Avec vin et échalotes', dureeMinutes: 8),
        EtapeCuisson(titre: 'Dresser', description: 'Dans assiette', dureeMinutes: 2),
      ],
      tempsPreparation: 15,
      tempsCuisson: 8,
      portions: 4,
      imageUrl: 'https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=400',
    ));

    // 33. Saumon Grillé
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Saumon Grillé au Citron',
      description: 'Saumon frais grillé avec herbes et citron',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Filet de saumon', quantite: '2', unite: 'pièces'),
        Ingredient(nom: 'Citron', quantite: '1', unite: 'pièce'),
        Ingredient(nom: 'Aneth', quantite: '10', unite: 'g'),
        Ingredient(nom: 'Huile d\'olive', quantite: '2', unite: 'c.à.s'),
        Ingredient(nom: 'Sel et poivre', quantite: 'à goût', unite: ''),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Préparer saumon', description: 'Assaisonner', dureeMinutes: 5),
        EtapeCuisson(titre: 'Griller', description: 'À la poêle ou grill', dureeMinutes: 10),
        EtapeCuisson(titre: 'Dresser', description: 'Avec citron et aneth', dureeMinutes: 2),
      ],
      tempsPreparation: 10,
      tempsCuisson: 10,
      portions: 2,
      imageUrl: 'https://images.unsplash.com/photo-1580959375944-abd7e991f971?w=400',
    ));

    // 34. Soupe à l'Oignon
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Soupe à l\'Oignon Gratinée',
      description: 'Soupe réconfortante avec croûte de fromage',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Oignons', quantite: '800', unite: 'g'),
        Ingredient(nom: 'Bouillon', quantite: '1000', unite: 'ml'),
        Ingredient(nom: 'Pain', quantite: '4', unite: 'tranches'),
        Ingredient(nom: 'Gruyère', quantite: '200', unite: 'g'),
        Ingredient(nom: 'Beurre', quantite: '50', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Étuver oignons', description: 'Dans le beurre', dureeMinutes: 20),
        EtapeCuisson(titre: 'Ajouter bouillon', description: 'Et mijoter', dureeMinutes: 30),
        EtapeCuisson(titre: 'Gratiner', description: 'Pain et fromage', dureeMinutes: 10),
      ],
      tempsPreparation: 15,
      tempsCuisson: 60,
      portions: 4,
      imageUrl: 'https://images.unsplash.com/photo-1547521694-7921c3c046d9?w=400',
    ));

    // 35. Croque-Monsieur
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Croque-Monsieur',
      description: 'Sandwich grillé avec jambon et fromage',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Pain de mie', quantite: '4', unite: 'tranches'),
        Ingredient(nom: 'Jambon', quantite: '100', unite: 'g'),
        Ingredient(nom: 'Fromage', quantite: '100', unite: 'g'),
        Ingredient(nom: 'Beurre', quantite: '30', unite: 'g'),
        Ingredient(nom: 'Moutarde', quantite: '1', unite: 'c.à.s'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Assembler', description: 'Jambon et fromage', dureeMinutes: 5),
        EtapeCuisson(titre: 'Beurrer', description: 'L\'extérieur', dureeMinutes: 2),
        EtapeCuisson(titre: 'Griller', description: 'À la poêle', dureeMinutes: 5),
      ],
      tempsPreparation: 10,
      tempsCuisson: 5,
      portions: 2,
      imageUrl: 'https://images.unsplash.com/photo-1614707267537-b85faf00021e?w=400',
    ));

    // 36. Omelette Fouettée
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Omelette Fouettée',
      description: 'Omelette légère et moelleuse',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Œufs', quantite: '3', unite: 'pièces'),
        Ingredient(nom: 'Beurre', quantite: '20', unite: 'g'),
        Ingredient(nom: 'Sel et poivre', quantite: 'à goût', unite: ''),
        Ingredient(nom: 'Herbes', quantite: '1', unite: 'c.à.s'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Battre les œufs', description: 'Bien légers', dureeMinutes: 3),
        EtapeCuisson(titre: 'Cuire', description: 'À la poêle beurrée', dureeMinutes: 4),
        EtapeCuisson(titre: 'Plier', description: 'Et servir', dureeMinutes: 1),
      ],
      tempsPreparation: 5,
      tempsCuisson: 4,
      portions: 1,
      imageUrl: 'https://images.unsplash.com/photo-1585238341710-57b0e4bee4b1?w=400',
    ));

    // 37. Salade Niçoise
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Salade Niçoise',
      description: 'Salade fraîche avec thon, œufs durs et olives',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Laitue', quantite: '1', unite: 'pièce'),
        Ingredient(nom: 'Thon en boîte', quantite: '200', unite: 'g'),
        Ingredient(nom: 'Œufs durs', quantite: '2', unite: 'pièces'),
        Ingredient(nom: 'Tomates', quantite: '3', unite: 'pièces'),
        Ingredient(nom: 'Olives noires', quantite: '100', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Cuire les œufs', description: '10 minutes', dureeMinutes: 10),
        EtapeCuisson(titre: 'Préparer laitue', description: 'Découper ingrédients', dureeMinutes: 10),
        EtapeCuisson(titre: 'Assembler', description: 'Et assaisonner', dureeMinutes: 5),
      ],
      tempsPreparation: 15,
      tempsCuisson: 10,
      portions: 4,
      imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400',
    ));

    // 38. Vinaigrette Maison
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Vinaigrette Classique',
      description: 'Sauce simple et incontournable pour les salades',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Vinaigre', quantite: '3', unite: 'c.à.s'),
        Ingredient(nom: 'Huile d\'olive', quantite: '9', unite: 'c.à.s'),
        Ingredient(nom: 'Moutarde', quantite: '1', unite: 'c.à.s'),
        Ingredient(nom: 'Sel et poivre', quantite: 'à goût', unite: ''),
        Ingredient(nom: 'Échalote', quantite: '1', unite: 'pièce'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Mélanger vinaigre', description: 'Et moutarde', dureeMinutes: 2),
        EtapeCuisson(titre: 'Ajouter huile', description: 'En filet', dureeMinutes: 2),
        EtapeCuisson(titre: 'Assaisonner', description: 'Sel, poivre', dureeMinutes: 1),
      ],
      tempsPreparation: 5,
      tempsCuisson: 0,
      portions: 8,
      imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400',
    ));

    // 39. Yaourt Maison
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Yaourt Maison',
      description: 'Yaourt frais préparé simplement',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Lait', quantite: '1000', unite: 'ml'),
        Ingredient(nom: 'Yaourt nature', quantite: '100', unite: 'g'),
        Ingredient(nom: 'Sucre', quantite: '40', unite: 'g'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Chauffer le lait', description: 'À 45°C', dureeMinutes: 15),
        EtapeCuisson(titre: 'Ajouter yaourt', description: 'Le diluer d\'abord', dureeMinutes: 5),
        EtapeCuisson(titre: 'Laisser reposer', description: 'Yaourtière 8h', dureeMinutes: 480),
      ],
      tempsPreparation: 10,
      tempsCuisson: 0,
      portions: 6,
      imageUrl: 'https://images.unsplash.com/photo-1488477181946-6428a0291840?w=400',
    ));

    // 40. Compote de Pommes
    recettes.add(Recette(
      id: uuid.v4(),
      nom: 'Compote de Pommes',
      description: 'Compote maison naturelle et simple',
      categorie: 'Autres recettes',
      ingredients: [
        Ingredient(nom: 'Pommes', quantite: '1000', unite: 'g'),
        Ingredient(nom: 'Sucre', quantite: '50', unite: 'g'),
        Ingredient(nom: 'Eau', quantite: '100', unite: 'ml'),
        Ingredient(nom: 'Cannelle', quantite: '1', unite: 'pincée'),
      ],
      etapesCuisson: [
        EtapeCuisson(titre: 'Préparer pommes', description: 'Peler et découper', dureeMinutes: 15),
        EtapeCuisson(titre: 'Cuire', description: '20 minutes', dureeMinutes: 20),
        EtapeCuisson(titre: 'Mixer', description: 'Ou écraser', dureeMinutes: 5),
      ],
      tempsPreparation: 15,
      tempsCuisson: 20,
      portions: 6,
      imageUrl: 'https://images.unsplash.com/photo-1599599810694-a5d2af21e452?w=400',
    ));

    // Initialiser le service avec les recettes
    RecetteService().init(recettes);
  }
}
