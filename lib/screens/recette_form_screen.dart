import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:convert';
import '../models/recette.dart';
import '../models/ingredient.dart';
import '../models/etape_cuisson.dart';
import '../services/recette_service.dart';

class RecetteFormScreen extends StatefulWidget {
  final Recette? recette; // null si création, non-null si édition

  const RecetteFormScreen({Key? key, this.recette}) : super(key: key);

  @override
  State<RecetteFormScreen> createState() => _RecetteFormScreenState();
}

class _RecetteFormScreenState extends State<RecetteFormScreen> {
  late TextEditingController _nomController;
  late TextEditingController _descriptionController;
  late TextEditingController _tempsPreparationController;
  late TextEditingController _tempsCuissonController;
  late TextEditingController _portionsController;
  late TextEditingController _categorieController;
  
  late TextEditingController _ingredientNomController;
  late TextEditingController _ingredientQuantiteController;
  late TextEditingController _ingredientUniteController;
  
  late TextEditingController _etapeTitreController;
  late TextEditingController _etapeDescriptionController;
  late TextEditingController _etapeDureeController;

  late List<Ingredient> _ingredients;
  late List<EtapeCuisson> _etapes;
  String? _imageBase64;
  String _selectedCategorie = 'Dessert';
  
  final ImagePicker _imagePicker = ImagePicker();

  @override
  void initState() {
    super.initState();
    
    if (widget.recette != null) {
      _nomController = TextEditingController(text: widget.recette!.nom);
      _descriptionController = TextEditingController(text: widget.recette!.description);
      _tempsPreparationController = TextEditingController(text: widget.recette!.tempsPreparation.toString());
      _tempsCuissonController = TextEditingController(text: widget.recette!.tempsCuisson.toString());
      _portionsController = TextEditingController(text: widget.recette!.portions.toString());
      _selectedCategorie = widget.recette!.categorie;
      _ingredients = List.from(widget.recette!.ingredients);
      _etapes = List.from(widget.recette!.etapesCuisson);
      _imageBase64 = widget.recette!.imageUrl.startsWith('http') ? null : widget.recette!.imageUrl;
    } else {
      _nomController = TextEditingController();
      _descriptionController = TextEditingController();
      _tempsPreparationController = TextEditingController();
      _tempsCuissonController = TextEditingController();
      _portionsController = TextEditingController();
      _ingredients = [];
      _etapes = [];
    }
    
    _categorieController = TextEditingController(text: _selectedCategorie);
    _ingredientNomController = TextEditingController();
    _ingredientQuantiteController = TextEditingController();
    _ingredientUniteController = TextEditingController();
    _etapeTitreController = TextEditingController();
    _etapeDescriptionController = TextEditingController();
    _etapeDureeController = TextEditingController();
  }

  @override
  void dispose() {
    _nomController.dispose();
    _descriptionController.dispose();
    _tempsPreparationController.dispose();
    _tempsCuissonController.dispose();
    _portionsController.dispose();
    _categorieController.dispose();
    _ingredientNomController.dispose();
    _ingredientQuantiteController.dispose();
    _ingredientUniteController.dispose();
    _etapeTitreController.dispose();
    _etapeDescriptionController.dispose();
    _etapeDureeController.dispose();
    super.dispose();
  }

  Future<void> _pickImageFromGallery() async {
    try {
      final XFile? pickedFile = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );
      
      if (pickedFile != null) {
        final bytes = await pickedFile.readAsBytes();
        setState(() {
          _imageBase64 = base64Encode(bytes);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur: $e')),
      );
    }
  }

  Future<void> _pickImageFromCamera() async {
    try {
      final XFile? pickedFile = await _imagePicker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );
      
      if (pickedFile != null) {
        final bytes = await pickedFile.readAsBytes();
        setState(() {
          _imageBase64 = base64Encode(bytes);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur: $e')),
      );
    }
  }

  void _removeImage() {
    setState(() {
      _imageBase64 = null;
    });
  }

  void _addIngredient() {
    if (_ingredientNomController.text.isEmpty ||
        _ingredientQuantiteController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Remplissez tous les champs')),
      );
      return;
    }

    setState(() {
      _ingredients.add(Ingredient(
        nom: _ingredientNomController.text,
        quantite: _ingredientQuantiteController.text,
        unite: _ingredientUniteController.text,
      ));
      _ingredientNomController.clear();
      _ingredientQuantiteController.clear();
      _ingredientUniteController.clear();
    });
  }

  void _removeIngredient(int index) {
    setState(() {
      _ingredients.removeAt(index);
    });
  }

  void _addEtape() {
    if (_etapeTitreController.text.isEmpty ||
        _etapeDescriptionController.text.isEmpty ||
        _etapeDureeController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Remplissez tous les champs')),
      );
      return;
    }

    setState(() {
      _etapes.add(EtapeCuisson(
        titre: _etapeTitreController.text,
        description: _etapeDescriptionController.text,
        dureeMinutes: int.parse(_etapeDureeController.text),
      ));
      _etapeTitreController.clear();
      _etapeDescriptionController.clear();
      _etapeDureeController.clear();
    });
  }

  void _removeEtape(int index) {
    setState(() {
      _etapes.removeAt(index);
    });
  }

  void _saveRecette() {
    if (_nomController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Le nom est obligatoire')),
      );
      return;
    }

    final service = RecetteService();
    
    if (widget.recette != null) {
      // Édition
      final updated = widget.recette!.copyWith(
        nom: _nomController.text,
        description: _descriptionController.text,
        categorie: _selectedCategorie,
        tempsPreparation: int.tryParse(_tempsPreparationController.text) ?? 0,
        tempsCuisson: int.tryParse(_tempsCuissonController.text) ?? 0,
        portions: int.tryParse(_portionsController.text) ?? 0,
        ingredients: _ingredients,
        etapesCuisson: _etapes,
        imageUrl: _imageBase64 ?? widget.recette!.imageUrl,
      );
      service.updateRecette(updated);
    } else {
      // Création
      final newRecette = Recette(
        id: DateTime.now().toString(),
        nom: _nomController.text,
        description: _descriptionController.text,
        categorie: _selectedCategorie,
        tempsPreparation: int.tryParse(_tempsPreparationController.text) ?? 0,
        tempsCuisson: int.tryParse(_tempsCuissonController.text) ?? 0,
        portions: int.tryParse(_portionsController.text) ?? 0,
        ingredients: _ingredients,
        etapesCuisson: _etapes,
        imageUrl: _imageBase64 ?? 'https://via.placeholder.com/400',
      );
      service.addRecette(newRecette);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(widget.recette != null
            ? 'Recette modifiée'
            : 'Recette créée'),
      ),
    );
    Navigator.pop(context, true);
  }

  void _deleteRecette() {
    if (widget.recette == null) return;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer la recette?'),
        content: Text('Êtes-vous sûr de supprimer "${_nomController.text}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              RecetteService().deleteRecette(widget.recette!.id);
              Navigator.pop(context);
              Navigator.pop(context, true);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Recette supprimée')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.recette != null ? 'Éditer recette' : 'Nouvelle recette'),
        actions: [
          if (widget.recette != null)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: _deleteRecette,
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            GestureDetector(
              onTap: () => _showImageOptions(),
              child: Container(
                width: double.infinity,
                height: 250,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue, width: 2),
                ),
                child: _imageBase64 != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.memory(
                          base64Decode(_imageBase64!),
                          fit: BoxFit.cover,
                        ),
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.image_not_supported,
                            size: 80,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 12),
                          const Text('Tap pour ajouter une photo'),
                        ],
                      ),
              ),
            ),
            if (_imageBase64 != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: ElevatedButton.icon(
                  onPressed: _removeImage,
                  icon: const Icon(Icons.delete),
                  label: const Text('Supprimer l\'image'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                ),
              ),
            const SizedBox(height: 24),

            // Nom
            TextField(
              controller: _nomController,
              decoration: InputDecoration(
                labelText: 'Nom de la recette *',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                prefixIcon: const Icon(Icons.restaurant),
              ),
            ),
            const SizedBox(height: 16),

            // Description
            TextField(
              controller: _descriptionController,
              decoration: InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),

            // Catégorie
            DropdownButtonFormField<String>(
              value: _selectedCategorie,
              decoration: InputDecoration(
                labelText: 'Catégorie',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
              items: const [
                DropdownMenuItem(value: 'Dessert', child: Text('Dessert')),
                DropdownMenuItem(value: 'Autres recettes', child: Text('Autres recettes')),
              ],
              onChanged: (value) {
                setState(() => _selectedCategorie = value!);
              },
            ),
            const SizedBox(height: 16),

            // Temps et portions
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _tempsPreparationController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Préparation (min)',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      prefixIcon: const Icon(Icons.schedule),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _tempsCuissonController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Cuisson (min)',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      prefixIcon: const Icon(Icons.local_fire_department),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _portionsController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Portions',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                prefixIcon: const Icon(Icons.people),
              ),
            ),
            const SizedBox(height: 24),

            // Ingrédients
            _buildSectionTitle('Ingrédients'),
            ..._ingredients.asMap().entries.map((entry) {
              final index = entry.key;
              final ingredient = entry.value;
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text(ingredient.nom),
                  subtitle: Text('${ingredient.quantite} ${ingredient.unite}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _removeIngredient(index),
                  ),
                ),
              );
            }),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: _ingredientNomController,
                    decoration: InputDecoration(
                      hintText: 'Nom',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _ingredientQuantiteController,
                    decoration: InputDecoration(
                      hintText: 'Quantité',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _ingredientUniteController,
                    decoration: InputDecoration(
                      hintText: 'Unité',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: _addIngredient,
              icon: const Icon(Icons.add),
              label: const Text('Ajouter ingrédient'),
            ),
            const SizedBox(height: 24),

            // Étapes
            _buildSectionTitle('Étapes de cuisson'),
            ..._etapes.asMap().entries.map((entry) {
              final index = entry.key;
              final etape = entry.value;
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text(etape.titre),
                  subtitle: Text('${etape.dureeMinutes} min - ${etape.description}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _removeEtape(index),
                  ),
                ),
              );
            }),
            const SizedBox(height: 12),
            TextField(
              controller: _etapeTitreController,
              decoration: InputDecoration(
                hintText: 'Titre de l\'étape',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _etapeDescriptionController,
              decoration: InputDecoration(
                hintText: 'Description',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _etapeDureeController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Durée (minutes)',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: _addEtape,
              icon: const Icon(Icons.add),
              label: const Text('Ajouter étape'),
            ),
            const SizedBox(height: 32),

            // Boutons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                    ),
                    child: const Text('Annuler'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _saveRecette,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    child: Text(widget.recette != null ? 'Modifier' : 'Créer'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  void _showImageOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Galerie'),
              onTap: () {
                Navigator.pop(context);
                _pickImageFromGallery();
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Caméra'),
              onTap: () {
                Navigator.pop(context);
                _pickImageFromCamera();
              },
            ),
          ],
        ),
      ),
    );
  }
}
