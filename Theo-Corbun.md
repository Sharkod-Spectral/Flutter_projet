# Projet Flutter – Jeu Simon

## Présentation

Dans le cadre du TP fil rouge, j’ai développé une application Flutter basée sur le jeu Simon.

Pour commencer, j’ai mis en place le mode de jeu principal, c’est-à-dire le mode infini, ainsi que toute l’architecture nécessaire : pages, navigation, logique du jeu, gestion d’état avec Provider et affichage du score.

Au fil de l’avancement, j’ai ajouté plusieurs niveaux de difficulté, une gestion des meilleurs scores et une sauvegarde locale des données.

L’objectif était d’obtenir une application fonctionnelle, stable et structurée, respectant les contraintes du TP.

---

## Fonctionnalités réalisées

### Home Page
- Page d’accueil avec navigation vers la sélection de mode.
- Icône utilisateur permettant d’accéder aux scores.
- Navigation via routes Flutter.

### Sélection du mode
- Page dédiée pour choisir la difficulté :
  - Easy
  - Medium
  - Hard
- La difficulté sélectionnée influence la vitesse du jeu.

---

### Mode Infini
- Génération d’une séquence de couleurs aléatoires.
- Illumination automatique des couleurs dans l’ordre.
- Illumination visuelle lors des clics du joueur.
- Vérification des clics utilisateur par rapport à la séquence.
- Allongement progressif de la séquence à chaque réussite.
- Gestion du Game Over.
- Blocage du bouton retour système pendant une partie.
- Boutons Start et Back masqués pendant le jeu.

---

### Gestion des difficultés
- **Mode facile** : vitesse lente.
- **Mode moyen** : vitesse normale.
- **Mode difficile** :
  - Accélération progressive à chaque point.
  - Paliers de vitesse renforcés aux scores :
    - 5, 15, 30, 40, 50 puis tous les +10
  - Affichage temporaire du message *SPEED UP !!!*.

---

### Scores
- Affichage du score pendant la partie.
- Best score sauvegardé pour chaque difficulté.
- Persistance locale des scores avec SharedPreferences.
- Page dédiée affichant les meilleurs scores par difficulté.

---

## TODO

### Ce qui est déjà fait
- [x] Home Page
- [x] Navigation entre les pages
- [x] Mode infini fonctionnel
- [x] Modes facile / moyen / difficile
- [x] Gestion de la vitesse selon la difficulté
- [x] Score en jeu
- [x] Best score par difficulté
- [x] Sauvegarde locale des scores
- [x] Page de consultation des scores
- [x] Blocage du retour pendant une partie

### Non implémenté (choix assumé)
- [ ] Système de connexion / compte utilisateur
- [ ] Sauvegarde des scores en ligne
- [ ] Base de données (SQL / Firebase)

---

## Technologies utilisées

- Flutter / Dart
- Provider
- SharedPreferences
- Material Design 3
- VS Code
- Android Studio (émulateur)

---

## Lancement du projet

Dans un terminal à la racine du projet :

```bash
flutter pub get
flutter run
