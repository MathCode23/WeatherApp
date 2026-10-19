# Weather App

Application météo développée avec Flutter. Elle peut être exécutée sur **Windows (application de bureau)** et sur un **émulateur Android**.

## Prérequis

Ce guide suppose que les éléments suivants sont déjà installés et configurés :

- [VS Code](https://code.visualstudio.com/) avec les extensions **Flutter** et **Dart**
- Le SDK **Flutter** (et Dart, inclus avec Flutter), ajouté au `PATH`
- **Android Studio** avec le SDK Android et un émulateur (AVD) créé (pour la cible Android)
- Le **mode développeur** de Windows activé (nécessaire pour certains plugins)

Pour vérifier que tout est en ordre :

```powershell
flutter doctor
```

Le résultat doit afficher `No issues found!`.

## 1. Récupérer le projet

```powershell
git clone https://devops.telecomste.fr/jullien.mathieu/weather_app.git
cd weather_app
```

Puis ouvrez le dossier dans VS Code.

## 2. Installer les dépendances

VS Code lance automatiquement `flutter pub get` à l'ouverture du projet. Sinon, exécutez-le dans le terminal :

```powershell
flutter pub get
```

## 3. Lancer l'application

### Depuis VS Code

1. Cliquez sur le **sélecteur d'appareil** en bas à droite de la fenêtre (ou `Ctrl + Maj + P` puis `Flutter: Select Device`).
2. Choisissez la cible :
   - **Windows (desktop)** pour l'application de bureau ;
   - votre **émulateur Android** (démarrez-le d'abord avec `Flutter: Launch Emulator` si besoin).
3. Appuyez sur `F5` (ou **Run > Start Debugging**). Pour lancer sans débogage : `Ctrl + F5`.

> Le premier build est long (plusieurs minutes).

### Depuis le terminal

Listez les appareils disponibles :

```powershell
flutter devices
```

Lancez ensuite l'application sur la cible souhaitée :

```powershell
flutter run -d windows           # Application de bureau Windows
flutter run -d emulator-5554     # Émulateur Android (remplacez par l'ID affiché)
```

Pour lancer les deux en parallèle, utilisez deux terminaux distincts.

## 4. Générer et installer l'application en release (Android)
 
La version release est optimisée : elle est plus rapide et plus légère que la version debug, et elle fonctionne sans PC connecté.
 
### Générer l'APK
 
À la racine du projet :
 
```powershell
flutter build apk --release
```
 
Le fichier généré se trouve ici :
 
```
build\app\outputs\flutter-apk\app-release.apk
```
 
### Installer sur un appareil
 
1. Branchez le téléphone (débogage USB activé) ou démarrez l'émulateur.
2. Vérifiez que l'appareil est détecté :
```powershell
flutter devices
```
 
3. Installez l'application :
```powershell
flutter install
```
 
Si plusieurs appareils sont connectés, précisez la cible :
 
```powershell
flutter install --release -d <identifiant_de_l_appareil>
```
 
L'application apparaît ensuite dans la liste des applications du téléphone et se lance comme n'importe quelle autre.

## Architecture du projet
 
### Vue d'ensemble
 
```
weather_app/
├── lib/            # Code source Dart (point d'entrée : main.dart)
├── android/        # Projet Android natif
├── windows/        # Projet Windows natif
├── test/           # Tests
└── pubspec.yaml    # Dépendances et configuration
```
 
### Dossier `lib/`
 
Le code est organisé par responsabilité : données, modèles, écrans, services et widgets réutilisables.
 
```
lib/
├── data/
│   └── demo_data.dart            # Données de démonstration
├── models/
│   ├── forecast.dart             # Modèle d'une prévision météo
│   └── place.dart                # Modèle d'une localisation (nom, latitude, longitude)
├── screens/
│   ├── home_screen.dart          # Écran principal : météo des localisations
│   └── settings_screen.dart      # Écran de gestion des localisations (ajout, suppression)
├── services/
│   ├── storage.dart              # Sauvegarde et lecture locale des localisations
│   └── weather_api.dart          # Appels à l'API météo
├── widgets/
│   ├── forecast_card.dart        # Carte affichant une prévision
│   ├── localisation_card.dart    # Carte affichant une localisation
│   ├── localisation_list.dart    # Liste des localisations
│   ├── weather_card.dart         # Carte affichant la météo d'une localisation
│   └── weather_list.dart         # Liste des cartes météo
├── format_temperature.dart       # Fonction utilitaire de formatage des températures
├── main.dart                     # Point d'entrée de l'application
└── weather_codes.dart            # Correspondance entre codes météo, libellés et icônes
```
 
| Dossier / fichier | Rôle |
| ----------------- | ---- |
| `main.dart` | Lance l'application et configure le thème et l'écran de départ |
| `models/` | Classes qui représentent les données manipulées (`Place`, `Forecast`) |
| `screens/` | Écrans complets de l'application, qui assemblent les widgets |
| `widgets/` | Composants d'interface réutilisables, sans logique métier |
| `services/` | Accès aux sources de données externes : réseau (`weather_api.dart`) et stockage local (`storage.dart`) |
| `data/` | Données statiques de démonstration |
| `format_temperature.dart`, `weather_codes.dart` | Utilitaires partagés |
