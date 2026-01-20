# 🎂 Recettes de Gâteaux - CookingList

Une application Flutter pour gérer, partager et consulter des recettes de gâteaux avec code QR et synchronisation Firebase.

## 📋 Table des matières

- [Fonctionnalités](#fonctionnalités)
- [Prérequis](#prérequis)
- [Installation](#installation)
- [Configuration Firebase](#configuration-firebase)
- [Structure du projet](#structure-du-projet)
- [Utilisation](#utilisation)
- [Architecture](#architecture)
- [Technologies utilisées](#technologies-utilisées)

## ✨ Fonctionnalités

- 📖 **Gestion des recettes** : Créer, lire, modifier et supprimer des recettes de gâteaux
- 👤 **Authentification utilisateur** : Connexion sécurisée avec Firebase
- 🔄 **Synchronisation Cloud** : Sauvegarde automatique avec Firebase
- 📱 **Code QR** : Générer et scanner des codes QR pour partager des recettes
- 📷 **Galerie d'images** : Ajouter des photos aux recettes
- 📋 **Listes d'étapes** : Gérer les ingrédients et étapes de cuisson
- 💾 **Import/Export** : Sauvegarder et charger les recettes localement

## 🛠️ Prérequis

- **Flutter** : >= 3.0.0
- **Dart** : >= 3.0.0
- **Firebase** : Configuration requise (voir [Configuration Firebase](#configuration-firebase))
- **Téléphone/Émulateur** : iOS ou Android

## 📦 Installation

### 1. Cloner le repository
```bash
git clone <votre-repo>
cd recettes_gateaux
```

### 2. Installer les dépendances
```bash
flutter pub get
```

### 3. Configurer Firebase
Voir la section [Configuration Firebase](#configuration-firebase)

### 4. Lancer l'application
```bash
flutter run
```

## 🔥 Configuration Firebase

### Étapes de configuration :

1. **Créer un projet Firebase**
   - Allez à [Firebase Console](https://console.firebase.google.com)
   - Créez un nouveau projet

2. **Configurer Realtime Database**
   - Allez à "Realtime Database"
   - Créez une base de données en mode test

3. **Ajouter les configurations**
   - Mettez à jour `lib/firebase_options.dart` avec vos clés Firebase
   - Pour **Android** : Téléchargez `google-services.json` dans `android/app/`
   - Pour **iOS** : Téléchargez `GoogleService-Info.plist` dans `ios/Runner/`

Pour plus de détails, consultez [FIREBASE_SETUP.md](FIREBASE_SETUP.md)

## 📂 Structure du projet

```
lib/
├── main.dart                           # Point d'entrée de l'application
├── firebase_options.dart               # Configuration Firebase
├── models/                             # Modèles de données
│   ├── recette.dart                   # Modèle Recette
│   ├── ingredient.dart                # Modèle Ingrédient
│   ├── etape_cuisson.dart             # Modèle Étape de cuisson
│   └── user.dart                      # Modèle Utilisateur
├── screens/                            # Écrans de l'application
│   ├── login_screen.dart              # Écran de connexion
│   ├── recettes_list_screen.dart      # Liste des recettes
│   ├── recette_detail_screen.dart     # Détails d'une recette
│   ├── recette_form_screen.dart       # Formulaire de création/édition
│   ├── qr_code_screen.dart            # Affichage code QR
│   └── qr_scanner_screen.dart         # Scan code QR
├── services/                           # Services métier
│   ├── recette_service.dart           # Gestion des recettes
│   ├── user_service.dart              # Gestion des utilisateurs
│   ├── export_import_service.dart     # Import/Export
│   └── recipe_service.dart            # Service recettes Firebase
└── utils/                              # Utilitaires
    └── recette_seeder.dart            # Données de test

assets/
├── images/                             # Images de l'application
└── fonts/                              # Polices personnalisées (optionnel)
```

## 🎯 Utilisation

### Écran de connexion
1. Lancez l'application
2. Entrez vos identifiants ou créez un compte
3. Connectez-vous avec Firebase

### Consulter les recettes
1. Accédez à la liste des recettes
2. Cliquez sur une recette pour voir les détails
3. Consultez les ingrédients et étapes de cuisson

### Créer une recette
1. Cliquez sur le bouton "Ajouter"
2. Remplissez le formulaire (nom, ingrédients, étapes)
3. Ajoutez une image (optionnel)
4. Enregistrez la recette

### Partager avec code QR
1. Ouvrez une recette
2. Générez un code QR
3. Scannez le code QR avec l'appareil photo
4. Partagez le code avec d'autres utilisateurs

### Importer/Exporter
- **Export** : Téléchargez vos recettes en JSON
- **Import** : Chargez des recettes depuis un fichier JSON

## 🏗️ Architecture

### Modèle MVVM
L'application suit le pattern MVVM :
- **Models** : Structures de données (`recette.dart`, `ingredient.dart`, etc.)
- **Views** : Écrans Flutter (`screens/`)
- **ViewModels/Services** : Logique métier (`services/`)

### Firebase Integration
- **Authentication** : Gestion des utilisateurs
- **Realtime Database** : Synchronisation des recettes en temps réel
- **Cloud Storage** : Stockage des images (optionnel)

## 🔧 Technologies utilisées

| Technologie | Utilisation |
|---|---|
| **Flutter** | Framework UI multiplateforme |
| **Dart** | Langage de programmation |
| **Firebase** | Backend et authentification |
| **QR Flutter** | Génération de codes QR |
| **Mobile Scanner** | Scan de codes QR |
| **Image Picker** | Sélection d'images |
| **UUID** | Génération d'identifiants uniques |

## 📱 Plateformes supportées

- ✅ Android
- ✅ iOS
- ⚠️ Web (partiellement)
- ⚠️ Windows/macOS (non testé)

## 🤝 Contribution

Les contributions sont bienvenues ! Veuillez :
1. Fork le projet
2. Créer une branche (`git checkout -b feature/AmazingFeature`)
3. Commit vos changements (`git commit -m 'Add AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📝 Licence

Ce projet est sous licence MIT. Voir le fichier LICENSE pour plus de détails.

## ✉️ Contact

Pour toute question ou suggestion, n'hésitez pas à nous contacter.