class RecipeService {
  static final RecipeService _instance = RecipeService._internal();
  late List<Map<String, dynamic>> _recipes = [];

  factory RecipeService() {
    return _instance;
  }

  RecipeService._internal() {
    _loadSampleData();
  }

  void _loadSampleData() {
    _recipes = [
      {
        'id': '1',
        'name': 'Gâteau au chocolat',
        'description': 'Chocolat noir 200g, Beurre 150g, Sucre 100g, Œufs 3, Farine 80g.\nPréchauffer le four à 180°C, faire fondre le chocolat et le beurre, ajouter le sucre et les œufs, incorporer la farine, cuire 25 minutes.',
        'category': 'Dessert',
        'prepTime': 15,
        'cookTime': 25,
        'servings': 6,
      },
      {
        'id': '2',
        'name': 'Gâteau au yaourt',
        'description': 'Yaourt nature 1, Farine 3 pots, Sucre 2 pots, Œufs 3, Levure 1 sachet.\nMélanger tous les ingrédients, verser dans un moule, cuire 35 minutes à 180°C.',
        'category': 'Dessert',
        'prepTime': 10,
        'cookTime': 35,
        'servings': 8,
      },
      {
        'id': '3',
        'name': 'Crêpes',
        'description': 'Farine 250g, Œufs 4, Lait 50cl, Sel 1 pincée.\nMélanger farine et œufs, ajouter le lait progressivement, cuire les crêpes à la poêle.',
        'category': 'Dessert',
        'prepTime': 10,
        'cookTime': 20,
        'servings': 4,
      },
      {
        'id': '4',
        'name': 'Brownie',
        'description': 'Chocolat 200g, Beurre 150g, Sucre 100g, Œufs 2, Farine 100g.\nFaire fondre chocolat et beurre, ajouter sucre et œufs, incorporer farine, cuire 20 minutes.',
        'category': 'Dessert',
        'prepTime': 15,
        'cookTime': 20,
        'servings': 8,
      },
      {
        'id': '5',
        'name': 'Tarte aux pommes',
        'description': 'Pâte brisée 1, Pommes 4, Sucre 50g, Beurre 20g.\nÉtaler la pâte, couper les pommes, disposer sur la pâte, cuire 35 minutes.',
        'category': 'Dessert',
        'prepTime': 20,
        'cookTime': 35,
        'servings': 6,
      },
      {
        'id': '6',
        'name': 'Mousse au chocolat',
        'description': 'Chocolat 200g, Œufs 4, Sel 1 pincée.\nFaire fondre le chocolat, monter les blancs en neige, incorporer délicatement, réfrigérer 2h.',
        'category': 'Dessert',
        'prepTime': 15,
        'cookTime': 120,
        'servings': 4,
      },
      {
        'id': '7',
        'name': 'Flan maison',
        'description': 'Lait 1L, Œufs 4, Sucre 120g, Vanille 1 gousse.\nChauffer le lait, mélanger œufs et sucre, cuire au four au bain-marie.',
        'category': 'Dessert',
        'prepTime': 15,
        'cookTime': 45,
        'servings': 6,
      },
      {
        'id': '8',
        'name': 'Cookies',
        'description': 'Farine 200g, Beurre 100g, Sucre 100g, Œuf 1, Pépites chocolat.\nMélanger ingrédients, former des cookies, cuire 12 minutes.',
        'category': 'Dessert',
        'prepTime': 10,
        'cookTime': 12,
        'servings': 12,
      },
      {
        'id': '9',
        'name': 'Clafoutis',
        'description': 'Cerises, Œufs 3, Sucre 100g, Farine 80g, Lait 30cl.\nMélanger les ingrédients, ajouter les cerises, cuire 40 minutes.',
        'category': 'Dessert',
        'prepTime': 15,
        'cookTime': 40,
        'servings': 6,
      },
      {
        'id': '10',
        'name': 'Riz au lait',
        'description': 'Riz 100g, Lait 1L, Sucre 80g.\nCuire le riz dans le lait, ajouter le sucre, laisser épaissir.',
        'category': 'Dessert',
        'prepTime': 10,
        'cookTime': 30,
        'servings': 4,
      },
      {
        'id': '11',
        'name': 'Cake marbré',
        'description': 'Farine 200g, Sucre 150g, Œufs 3, Beurre 100g, Cacao.\nPréparer la pâte, séparer en deux, ajouter cacao, cuire 40 minutes.',
        'category': 'Autres recettes',
        'prepTime': 15,
        'cookTime': 40,
        'servings': 8,
      },
      {
        'id': '12',
        'name': 'Cake citron',
        'description': 'Farine 200g, Sucre 150g, Œufs 3, Citron 1.\nMélanger ingrédients, ajouter citron, cuire 40 minutes.',
        'category': 'Autres recettes',
        'prepTime': 15,
        'cookTime': 40,
        'servings': 8,
      },
      {
        'id': '13',
        'name': 'Gâteau banane',
        'description': 'Bananes 3, Farine 200g, Sucre 120g, Œufs 2.\nÉcraser les bananes, mélanger ingrédients, cuire 35 minutes.',
        'category': 'Autres recettes',
        'prepTime': 10,
        'cookTime': 35,
        'servings': 6,
      },
      {
        'id': '14',
        'name': 'Gâteau à la noix de coco',
        'description': 'Noix de coco 150g, Sucre 120g, Œufs 3.\nMélanger ingrédients, cuire 30 minutes.',
        'category': 'Autres recettes',
        'prepTime': 10,
        'cookTime': 30,
        'servings': 6,
      },
      {
        'id': '15',
        'name': 'Gâteau sans cuisson',
        'description': 'Biscuits, Beurre, Chocolat.\nÉcraser biscuits, mélanger beurre, réfrigérer.',
        'category': 'Autres recettes',
        'prepTime': 15,
        'cookTime': 120,
        'servings': 8,
      },
      {
        'id': '16',
        'name': 'Cheesecake',
        'description': 'Fromage frais, Biscuits, Beurre, Sucre.\nPréparer la base, ajouter la crème, réfrigérer.',
        'category': 'Autres recettes',
        'prepTime': 20,
        'cookTime': 120,
        'servings': 10,
      },
      {
        'id': '17',
        'name': 'Gâteau au miel',
        'description': 'Miel, Farine, Œufs, Sucre.\nMélanger ingrédients, cuire 40 minutes.',
        'category': 'Autres recettes',
        'prepTime': 10,
        'cookTime': 40,
        'servings': 8,
      },
      {
        'id': '18',
        'name': 'Gâteau de semoule',
        'description': 'Semoule, Lait, Sucre.\nCuire la semoule, ajouter sucre, refroidir.',
        'category': 'Autres recettes',
        'prepTime': 10,
        'cookTime': 30,
        'servings': 6,
      },
      {
        'id': '19',
        'name': 'Gâteau aux carottes',
        'description': 'Carottes râpées, Farine, Œufs, Sucre.\nMélanger ingrédients, cuire 45 minutes.',
        'category': 'Autres recettes',
        'prepTime': 15,
        'cookTime': 45,
        'servings': 8,
      },
      {
        'id': '20',
        'name': 'Cake aux fruits',
        'description': 'Fruits secs, Farine, Œufs, Sucre.\nMélanger ingrédients, cuire 45 minutes.',
        'category': 'Autres recettes',
        'prepTime': 15,
        'cookTime': 45,
        'servings': 8,
      },
    ];
  }

  List<Map<String, dynamic>> getAllRecipes() {
    return _recipes;
  }

  List<Map<String, dynamic>> getRecipesByCategory(String category) {
    return _recipes.where((recipe) => recipe['category'] == category).toList();
  }

  void addRecipe(String name, String description, String category, [int prepTime = 0, int cookTime = 0, int servings = 0]) {
    _recipes.add({
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'name': name,
      'description': description,
      'category': category,
      'prepTime': prepTime,
      'cookTime': cookTime,
      'servings': servings,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }

  void deleteRecipe(String recipeId) {
    _recipes.removeWhere((recipe) => recipe['id'] == recipeId);
  }

  void addIngredientToRecipe(String recipeId, String ingredientName, String quantity) {
    final index = _recipes.indexWhere((recipe) => recipe['id'] == recipeId);
    if (index != -1) {
      if (_recipes[index]['ingredients'] == null) {
        _recipes[index]['ingredients'] = [];
      }
      _recipes[index]['ingredients'].add({
        'name': ingredientName,
        'quantity': quantity,
      });
    }
  }

  void updateIngredient(String recipeId, int ingredientIndex, String ingredientName, String quantity) {
    final index = _recipes.indexWhere((recipe) => recipe['id'] == recipeId);
    if (index != -1 && _recipes[index]['ingredients'] != null && ingredientIndex < _recipes[index]['ingredients'].length) {
      _recipes[index]['ingredients'][ingredientIndex] = {
        'name': ingredientName,
        'quantity': quantity,
      };
    }
  }

  void deleteIngredient(String recipeId, int ingredientIndex) {
    final index = _recipes.indexWhere((recipe) => recipe['id'] == recipeId);
    if (index != -1 && _recipes[index]['ingredients'] != null && ingredientIndex < _recipes[index]['ingredients'].length) {
      _recipes[index]['ingredients'].removeAt(ingredientIndex);
    }
  }

  List<Map<String, dynamic>> getIngredients(String recipeId) {
    final recipe = _recipes.firstWhere((r) => r['id'] == recipeId, orElse: () => {});
    return List<Map<String, dynamic>>.from(recipe['ingredients'] ?? []);
  }

  void updateRecipeImage(String recipeId, String imagePath) {
    final index = _recipes.indexWhere((recipe) => recipe['id'] == recipeId);
    if (index != -1) {
      _recipes[index]['imagePath'] = imagePath;
    }
  }

  String? getRecipeImage(String recipeId) {
    final recipe = _recipes.firstWhere((r) => r['id'] == recipeId, orElse: () => {});
    return recipe['imagePath'];
  }

  void deleteRecipeImage(String recipeId) {
    final index = _recipes.indexWhere((recipe) => recipe['id'] == recipeId);
    if (index != -1) {
      _recipes[index].remove('imagePath');
    }
  }

  Map<String, int> getAllIngredientsWithCount() {
    Map<String, int> ingredientCount = {};
    
    for (var recipe in _recipes) {
      final ingredients = recipe['ingredients'] as List?;
      if (ingredients != null) {
        for (var ingredient in ingredients) {
          final name = ingredient['name'] as String?;
          if (name != null && name.isNotEmpty) {
            ingredientCount[name] = (ingredientCount[name] ?? 0) + 1;
          }
        }
      }
    }
    
    return ingredientCount;
  }

  List<String> getAllIngredientsForCategory(String category) {
    Set<String> ingredients = {};
    final categoryRecipes = _recipes.where((r) => r['category'] == category).toList();
    
    for (var recipe in categoryRecipes) {
      final recipeIngredients = recipe['ingredients'] as List?;
      if (recipeIngredients != null) {
        for (var ingredient in recipeIngredients) {
          final name = ingredient['name'] as String?;
          if (name != null && name.isNotEmpty) {
            ingredients.add(name);
          }
        }
      }
    }
    
    return ingredients.toList()..sort();
  }

  void updateRecipeDescription(String recipeId, String description) {
    final index = _recipes.indexWhere((recipe) => recipe['id'] == recipeId);
    if (index != -1) {
      _recipes[index]['description'] = description;
    }
  }
}
