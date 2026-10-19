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

## 5. Commandes utiles pendant l'exécution

| Touche | Action |
| ------ | ------ |
| `r`    | Hot reload (applique les modifications sans perdre l'état) |
| `R`    | Hot restart (redémarre l'application) |
| `q`    | Quitter l'application |

## Structure du projet

```
weather_app/
├── lib/            # Code source Dart (point d'entrée : main.dart)
├── android/        # Projet Android natif
├── windows/        # Projet Windows natif
├── test/           # Tests
└── pubspec.yaml    # Dépendances et configuration
```