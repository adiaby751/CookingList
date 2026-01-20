import 'package:flutter/material.dart';
import '../models/recette.dart';
import '../services/recette_service.dart';
import 'recette_detail_screen.dart';
import 'recette_form_screen.dart';
import 'qr_scanner_screen.dart';
import 'login_screen.dart';

class RecettesListScreen extends StatefulWidget {
  const RecettesListScreen({Key? key}) : super(key: key);

  @override
  State<RecettesListScreen> createState() => _RecettesListScreenState();
}

class _RecettesListScreenState extends State<RecettesListScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final _recetteService = RecetteService();
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CookingList'),
        centerTitle: true,
        actions: [
          PopupMenuButton(
            itemBuilder: (BuildContext context) => [
              PopupMenuItem(
                child: const Text('Se déconnecter'),
                onTap: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },
              ),
            ],
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Autres recettes'),
            Tab(text: 'Dessert'),
            Tab(text: 'Liste des ingrédients'),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Rechercher une recette...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
              ),
              onChanged: (value) {
                setState(() => _searchQuery = value);
              },
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildRecettesList('Autres recettes'),
                _buildRecettesList('Dessert'),
                _buildIngredientsView(),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const RecetteFormScreen(),
            ),
          );
          if (result == true) {
            setState(() {});
          }
        },
        tooltip: 'Créer une recette',
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        child: Container(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 16),
              FloatingActionButton(
                mini: true,
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const QrScannerScreen(),
                    ),
                  );
                },
                tooltip: 'Scanner QR Code',
                child: const Icon(Icons.qr_code_scanner),
              ),
              const SizedBox(width: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecettesList(String categorie) {
    final recettes = _recetteService.getRecettesByCategorie(categorie);
    
    final filtered = _searchQuery.isEmpty
        ? recettes
        : recettes
            .where((r) =>
                r.nom.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                r.description.toLowerCase().contains(_searchQuery.toLowerCase()))
            .toList();

    if (filtered.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cake, size: 64, color: Colors.grey[300]),
            const SizedBox(height: 16),
            Text(
              'Aucune recette trouvée',
              style: TextStyle(color: Colors.grey[600], fontSize: 16),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final recette = filtered[index];
        return StatefulBuilder(
          builder: (context, setState) => RecetteCard(
            recette: recette,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => RecetteDetailScreen(recette: recette),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildIngredientsView() {
    final allRecettes = _recetteService.getAllRecettes();
    final ingredientMap = <String, int>{}; // Map nom -> nombre d'utilisations

    // Compter les occurrences de chaque ingrédient
    for (var recette in allRecettes) {
      for (var ingredient in recette.ingredients) {
        final key = ingredient.nom.toLowerCase();
        ingredientMap[key] = (ingredientMap[key] ?? 0) + 1;
      }
    }

    if (ingredientMap.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_basket, size: 64, color: Colors.grey[300]),
            const SizedBox(height: 16),
            Text(
              'Aucun ingrédient enregistré',
              style: TextStyle(color: Colors.grey[600], fontSize: 16),
            ),
          ],
        ),
      );
    }

    // Trier les ingrédients par fréquence d'utilisation (ordre décroissant)
    final sortedIngredients = ingredientMap.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            'https://cdn.pratico-pratiques.com/app/uploads/sites/2/2022/11/07120727/gateau-d-anniversaire-aux-confettis.jpg',
          ),
          fit: BoxFit.cover,
          opacity: 0.15,
        ),
      ),
      child: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: sortedIngredients.length,
        itemBuilder: (context, index) {
          final entry = sortedIngredients[index];
          final ingredientName = entry.key;
          final usageCount = entry.value;

          // Capitaliser la première lettre
          final displayName =
              ingredientName[0].toUpperCase() + ingredientName.substring(1);

          return Card(
            margin: const EdgeInsets.all(8),
            elevation: 2,
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.shopping_basket,
                  color: Colors.blue,
                  size: 24,
                ),
              ),
              title: Text(
                displayName,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(
                'Utilisé dans $usageCount recette${usageCount > 1 ? 's' : ''}',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.blue[200]!),
                ),
                child: Text(
                  '$usageCount',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.blue,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class RecetteCard extends StatelessWidget {
  final Recette recette;
  final VoidCallback onTap;

  const RecetteCard({
    Key? key,
    required this.recette,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 80,
            width: double.infinity,
            color: Colors.grey[200],
            child: const Center(
              child: Icon(Icons.cake, size: 60),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  recette.nom,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  recette.description,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    Chip(
                      label: Text(
                        '${recette.tempsPreparation} min prép',
                        style: const TextStyle(fontSize: 12),
                      ),
                      avatar: const Icon(Icons.schedule, size: 16),
                    ),
                    Chip(
                      label: Text(
                        '${recette.tempsCuisson} min cuisson',
                        style: const TextStyle(fontSize: 12),
                      ),
                      avatar: const Icon(Icons.local_fire_department, size: 16),
                    ),
                    Chip(
                      label: Text(
                        '${recette.portions} portions',
                        style: const TextStyle(fontSize: 12),
                      ),
                      avatar: const Icon(Icons.people, size: 16),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.info, color: Colors.blue),
                      onPressed: onTap,
                      tooltip: 'Voir détails',
                    ),
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.orange),
                      onPressed: () async {
                        final result = await Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => RecetteFormScreen(recette: recette),
                          ),
                        );
                        if (result == true) {
                          // Refresh parent
                        }
                      },
                      tooltip: 'Éditer',
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Supprimer?'),
                            content: Text('Supprimer "${recette.nom}"?'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Annuler'),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  RecetteService().deleteRecette(recette.id);
                                  Navigator.pop(context);
                                  // Refresh parent
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                ),
                                child: const Text('Supprimer'),
                              ),
                            ],
                          ),
                        );
                      },
                      tooltip: 'Supprimer',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
