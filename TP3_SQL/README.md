# TP3 SQL – Clients et commandes

**Auteur :** Laure Bonnefond  
**Formation :** Mastère IA, Dev & Data – IPSSI  
**Environnement :** PostgreSQL / pgAdmin 4

## Objectif

Manipuler une base de données relationnelle permettant de gérer des clients, des commandes et leurs lignes de produits.

## Tables utilisées

- `client` : informations relatives aux clients.
- `commande` : informations relatives aux commandes.
- `commande_ligne` : détail des produits commandés.
- `commande_category` : descriptif des catégories de commandes, créée pendant le TP.

## Exercices réalisés

| N° | Objectif |
|---|---|
| 1 | Recherche d'un utilisateur avec SHA1 |
| 2 | Produits présents sur plusieurs commandes |
| 3 | Liste des identifiants des commandes associées |
| 4 | Calcul du prix total par ligne |
| 5 | Calcul du montant total par commande |
| 6 | Enregistrement des montants des commandes |
| 7 | Montant global par mois |
| 8 | Classement des 10 meilleurs clients |
| 9 | Montant global par date |
| 10 | Ajout d'une colonne category |
| 11 | Classification des commandes |
| 12 | Création de la table des catégories |
| 13 | Insertion des catégories |
| 14 | Suppression des anciennes commandes |

## Notions abordées

- Requêtes SELECT et filtres WHERE
- Jointures et alias
- Fonctions d'agrégation
- GROUP BY et HAVING
- DISTINCT et STRING_AGG
- Sous-requêtes
- CASE WHEN
- CREATE TABLE et ALTER TABLE
- INSERT, UPDATE et DELETE
- Intégrité référentielle

## Exécution

Importer les données initiales dans PostgreSQL, puis exécuter les exercices dans l'ordre numérique.

L'exercice 14 modifie définitivement les données. Il doit être exécuté en dernier.

## Résultats

Les 14 exercices ont été réalisés dans pgAdmin.

La suppression des 24 commandes antérieures au 1er février 2019 a été effectuée et les vérifications finales ont été réalisées.
