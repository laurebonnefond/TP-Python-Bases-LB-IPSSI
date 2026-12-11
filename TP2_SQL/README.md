# TP2 SQL – Villes et départements

**Auteur :** Laure Bonnefond  
**Formation :** Mastère IA, Dev & Data – IPSSI  
**Environnement :** PostgreSQL / pgAdmin 4  
**Base de données :** tp2_villes

## Objectif

Exploiter une base de données géographiques et démographiques des communes et départements français à l'aide de requêtes SQL.

## Tables utilisées

- `villes_france_free` : informations relatives aux communes françaises, notamment leur population, leur superficie et leur département.
- `departement` : informations relatives aux départements français.

## Exercices réalisés

| N° | Objectif |
|---|---|
| 1 | Les 10 villes les plus peuplées en 2012 |
| 2 | Les 50 villes ayant la plus faible superficie |
| 3 | Les départements d'outre-mer dont le code commence par 97 |
| 4 | Les 10 villes les plus peuplées avec leur département |
| 5 | Le nombre de communes par département |
| 6 | Les 10 plus grands départements en superficie estimée |
| 7 | Le nombre de villes dont le nom commence par Saint |
| 8 | Les noms de villes présents plusieurs fois |
| 9 | Les villes dont la superficie dépasse la moyenne |
| 10 | Les départements comptant plus de 2 millions d'habitants en 2012 |
| 11 | Le remplacement des tirets par des espaces dans les noms commençant par SAINT- |

## Notions SQL abordées

- SELECT, FROM et WHERE
- ORDER BY, ASC, DESC et LIMIT
- INNER JOIN et LEFT JOIN
- Alias de tables et de colonnes
- COUNT, SUM et AVG
- GROUP BY et HAVING
- LIKE et ILIKE
- UPPER
- Sous-requêtes
- UPDATE et REPLACE

## Fichier fourni

`TP2_villes_exos.sql` : script SQL contenant les 11 exercices commentés.

## Exécution

1. Créer la base de données PostgreSQL `tp2_villes`.
2. Importer les données initiales fournies pour le TP.
3. Ouvrir le fichier SQL dans pgAdmin.
4. Exécuter les exercices dans l'ordre numérique.

## Précautions

L'exercice 11 modifie les données de la table `villes_france_free`.

Des requêtes de vérification avant et après modification sont incluses dans le script.

Les superficies départementales sont estimées à partir de la somme des superficies des communes présentes dans la base.
