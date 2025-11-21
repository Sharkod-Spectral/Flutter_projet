# Projet Flutter – Jeu Simon

## Présentation

Dans le cadre du TP fil rouge, j’ai développé une application Flutter basée sur le jeu Simon.
Pour commencer, j’ai mis en place le mode de jeu principal, c’est-à-dire le mode infini, ainsi que toute l’architecture nécessaire : pages, navigation, logique du jeu, gestion d’état avec Provider et affichage du score.

L’objectif était d’obtenir un mode de base entièrement fonctionnel, ce qui est le cas.
La suite du projet consiste à ajouter des fonctionnalités plus avancées comme différents modes de difficulté, un tableau de scores et un système de connexion.

## Fonctionnalités réalisées

### Home Page
- Page d’accueil simple avec navigation vers la page du jeu.
- Router Flutter fonctionnel (minimum 2 pages comme demandé dans le TP).

### Mode Infini
- Génération d’une séquence de couleurs aléatoires.
- Illumination automatique des couleurs dans l’ordre.
- Illumination des couleurs lorsque le joueur clique dessus.
- Vérification du clic utilisateur par rapport à la séquence.
- Allongement de la séquence à chaque réussite.
- Gestion du Game Over.
- Affichage du score.
- Bouton Start pour recommencer une partie.

### Score en mode infini
- Score qui augmente à chaque étape.
- Réinitialisation au début d’une nouvelle partie.

## TODO

### Ce qui est déjà fait
- [x] Home Page
- [x] Mode infini fonctionnel
- [x] Score du mode infini
- [x] Illumination lors d’un clic joueur

### À venir
- [ ] Mode facile
- [ ] Mode moyen
- [ ] Mode difficile
- [ ] Tableau de score général
- [ ] Affichage du score final à la fin de la partie
- [ ] Système de connexion / compte utilisateur
- [ ] Sauvegarde des scores en ligne
- [ ] Mémoire locale du mode choisi (facile / moyen / difficile)

## Technologies utilisées

- Flutter / Dart
- Provider
- Material Design 3
- VS Code pour le développement
- Android Studio pour l’émulateur

## Lancement du projet

Dans un terminal à la racine du projet :

flutter pub get
flutter run