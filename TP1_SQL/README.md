# TP1 – SQL avec PostgreSQL

## Objectif
Découvrir et pratiquer les requêtes SQL sur les tables `customer`, `salesman` et `orders`.

## Fichiers
- `donnees_postgresql.sql` : création et alimentation des trois tables (8 clients, 6 vendeurs, 12 commandes dans le jeu initial).
- `TP1_SQL_exercices.sql` : six exercices officiels, vérification des clients sans commande et exercices supplémentaires.

## Exécution
Dans pgAdmin, sélectionner une base dédiée, exécuter le script de données si nécessaire, puis sélectionner et exécuter les requêtes du fichier d'exercices.

**Attention :** le script de données supprime et recrée les tables. Ne pas le relancer sur une base dont on souhaite conserver les modifications.

## Exercices
1. Vendeurs de Paris ou Rome (`IN`).
2. Filtrage des montants (`BETWEEN`, `NOT IN`).
3. Vendeurs et clients de villes différentes (`INNER JOIN`, commission > 12 %).
4. Détails des commandes (jointures de trois tables).
5. Jointures avec `USING` et distinction des villes du client et du vendeur.
6. Rapport chronologique (`LEFT JOIN`, `ORDER BY ... ASC`) et recherche des clients sans commande (`IS NULL`).

## Vérifications locales
Les exercices 5 et 6 ont donné 12 lignes dans pgAdmin. La recherche des clients sans commande a donné 0 ligne : tous les clients ont commandé dans le jeu testé.
La présentation des colonnes de Q5 et la sélection complète de Q1 ont ensuite été ajustées dans le fichier GitHub ; ces ajustements restent à retester localement.
