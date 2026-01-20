# Configuration Firebase

Pour que l'application communique avec votre base de données Firebase, vous devez configurer les clés Firebase.

## Étapes:

1. Allez à [Firebase Console](https://console.firebase.google.com)
2. Sélectionnez votre projet `cookinglist-efc67`
3. Cliquez sur "Paramètres du projet" (roue dentée en haut à gauche)
4. Onglet "Vos applications" → Sélectionnez votre plateforme (Web, Android, iOS, etc.)
5. Copiez la configuration Firebase

## Pour le Web:
- Cliquez sur l'icône web (</>)
- Vous verrez une configuration ressemblant à:

```javascript
const firebaseConfig = {
  apiKey: "AIzaSyC...",
  authDomain: "cookinglist-efc67.firebaseapp.com",
  projectId: "cookinglist-efc67",
  storageBucket: "cookinglist-efc67.appspot.com",
  messagingSenderId: "123456789",
  appId: "1:123456789:web:abcdefg...",
  databaseURL: "https://cookinglist-efc67-default-rtdb.firebaseio.com"
};
```

## Mettez à jour le fichier `lib/firebase_options.dart`:

Remplacez les valeurs placeholder (AIzaSyC0yw-KMPKQ-T5L5h0L5h0L5h0L5h0L5h0, etc.) par les vraies valeurs de votre projet.

### Pour Android:
1. Dans Firebase Console, allez à "Android"
2. Téléchargez le fichier `google-services.json`
3. Placez-le dans `android/app/google-services.json`

### Pour iOS:
1. Dans Firebase Console, allez à "iOS"
2. Téléchargez le fichier `GoogleService-Info.plist`
3. Placez-le dans `ios/Runner/GoogleService-Info.plist`

## Autoriser la base de données (Règles Firestore):

Dans Firebase Console:
1. Allez à "Realtime Database"
2. Onglet "Règles"
3. Remplacez par:

```json
{
  "rules": {
    "recipes": {
      ".read": "auth != null",
      ".write": "auth != null",
      "$uid": {
        ".read": "auth != null",
        ".write": "auth.uid == $uid || root.child('recipes').child($uid).child('public').val() === true"
      }
    }
  }
}
```

Cliquez sur "Publier"

## Ensuite:
Installez les packages avec:
```bash
flutter pub get
```

Et relancez l'application:
```bash
flutter run
```
