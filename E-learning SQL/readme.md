# 🎓 Projet SQL Avancé : Analyse d'une Plateforme E-learning

Ce projet consiste en la conception, l'implémentation et l'analyse d'une base de données relationnelle pour une plateforme de cours en ligne. Il simule un environnement réel couvrant la gestion des utilisateurs, des inscriptions, des paiements et le suivi pédagogique.

**Réalisé par :** Frank Kenfack et Frédérique Meyap

---

## 🛠 Technologies utilisées

* **Langage :** SQL (MySQL)
* **Outils :** DBeaver, GitHub
* **Concepts clés :** Modélisation relationnelle, Jointures complexes, Sous-requêtes, Vues, Indexation, Transactions ACID.

---

## 📂 Structure du projet

Le code SQL est organisé en scripts pour faciliter la lecture et l'exécution :

* `01_schema.sql` : Création des tables et des contraintes d'intégrité.
* `02_data.sql` : Insertion du jeu de données de test (Data Seeding).
* `03_analysis.sql` : Requêtes d'analyse métier et pédagogique.
* `04_optimization_security.sql` : Vues, Index et Transactions.

---

## 🚀 Fonctionnalités et Missions réalisées

### 1. Architecture de la Base de Données (Missions 1 & 2)
Création d'un schéma relationnel robuste avec 4 tables principales :
* **Users** : Gestion des étudiants.
* **Courses** : Catalogue des cours avec validation des prix (`CHECK > 0`).
* **Enrollments** : Table de liaison (Many-to-Many) avec suivi de la progression.
* **Payments** : Historique des transactions financières.
* *Sécurité :* Mise en place de Clés Étrangères (FK) et de contraintes `CHECK` (progression entre 0 et 100%).

### 2. Analyse Business & Marketing (Mission 3)
Extraction d'indicateurs clés de performance (KPIs) :
* Identification des cours les plus populaires.
* Calcul du Chiffre d'Affaires estimé par cours.
* Détection des "Meilleurs Clients" (achats multiples) via `HAVING`.
* Identification des utilisateurs "gratuits" (jamais payé) via `LEFT JOIN ... IS NULL`.

### 3. Analyse Pédagogique (Mission 4)
Suivi de l'engagement des étudiants :
* Calcul de la progression moyenne par cours.
* Détection des abandons précoces (progression < 25%).
* Identification des **cours à risque** (mauvaise moyenne et faible rétention).

### 4. Logique Avancée & Sous-requêtes (Mission 5)
Utilisation de techniques SQL avancées pour des segments précis :
* Comparaison de valeurs par rapport à une moyenne dynamique (Sous-requête scalaire).
* Filtrage complexe avec `IN` et `NOT IN`.
* Logique d'exclusion pour trouver les cours n'ayant généré aucun revenu.

### 5. Automatisation avec les Vues (Mission 6)
Création de vues virtuelles pour simplifier l'accès aux données :
* `v_active_users` : Liste dynamique des utilisateurs actifs.
* `v_monthly_revenue` : Tableau de bord financier par mois.
* `v_popular_courses` : Classement temps réel des inscriptions.

### 6. Performance & Indexation (Mission 7)
Optimisation des temps de réponse :
* Audit des requêtes lentes avec `EXPLAIN`.
* Création d'**Index** stratégiques sur les colonnes fréquemment recherchées (`email`, `paid_at`, clés étrangères).
* Réduction du coût des requêtes (passage de `ALL` à `REF`).

### 7. Sécurité des Données & Transactions (Mission 8)
Gestion de l'intégrité des données financières :
* Utilisation de `START TRANSACTION`, `COMMIT` et `ROLLBACK`.
* Mise en place de **SAVEPOINT** pour gérer des erreurs partielles sans perdre toute la transaction.

---

## 📝 Comment utiliser ce projet

1.  Cloner ce dépôt.
2.  Importer le fichier `01_schema.sql` dans votre SGBD pour créer la structure.
3.  Exécuter `02_data.sql` pour peupler la base.
4.  Lancer les requêtes des fichiers suivants pour tester les analyses.

---

*Projet réalisé dans le cadre d'un TP SQL Avancé - 2024*