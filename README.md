# 🏆 ELITECUP — Gestion de Tournoi de Football (Format UCL)

Application multiplateforme (Android & Web) développée avec **Flutter** et **Firebase**, inspirée du nouveau format de la Ligue des Champions de l'UEFA (32 équipes, 4 chapeaux, phase de ligue et phase finale).

## 🌐 Démo en ligne
* **Application Web :** [https://first-project-ever-38e8b.web.app](https://first-project-ever-38e8b.web.app)

## ✨ Fonctionnalités principales
* **Tirage au sort à 4 chapeaux (UCL Draw) :** Génération automatique du calendrier avec protection des pays.
* **Synchronisation en temps réel :** Mises à jour instantanées des scores et des statistiques via **Cloud Firestore**.
* **Classement dynamique :** Calcul automatique des points, différence de buts, buts marqués et **Fair Play** (cartons jaunes/rouges).
* **Arbre à élimination directe (Knockout) :** Visualisation interactive du tableau (R16 → QF → SF → Finale) dessinée avec `CustomPainter`.
* **Tableau de bord des statistiques :** Meilleure attaque, meilleure défense, passes décisives, cartons et recherche rapide d'équipes.

## 🛠️ Technologies utilisées
* **Frontend :** Flutter (Dart)
* **Backend & Base de données :** Firebase Authentication & Cloud Firestore
* **Hébergement Web :** Firebase Hosting

## 👥 Équipe du projet
* **Mohammed LHAOUCHI** (APOGEE : 2311222)
* **Souhail JAMIL** (APOGEE : 2311426)

*Projet réalisé en binôme (Pair Programming).*

## 🚀 Installation locale
```bash
git clone [https://github.com/souhailjamil06-ship-it/elitecup-flutter.git](https://github.com/souhailjamil06-ship-it/elitecup-flutter.git)
cd elitecup-flutter
flutter pub get
flutter run
