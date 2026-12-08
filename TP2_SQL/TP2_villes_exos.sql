
-- =====================================================
-- TP 2 : VILLES ET DEPARTEMENTS
-- Base PostgreSQL : tp2_villes
-- =====================================================


-- EXERCICE 1
-- Les 10 villes les plus peuplees en 2012

SELECT ville_nom_reel, ville_population_2012
FROM villes_france_free
ORDER BY ville_population_2012 DESC
LIMIT 10;


-- EXERCICE 2
-- Les 50 villes ayant la plus faible superficie

SELECT ville_nom_reel, ville_surface
FROM villes_france_free
ORDER BY ville_surface ASC
LIMIT 50;


-- EXERCICE 3
-- Les departements d'outre-mer dont le code commence par 97

SELECT departement_code, departement_nom
FROM departement
WHERE departement_code LIKE '97%';


-- EXERCICE 4
-- Les 10 villes les plus peuplees en 2012 avec leur departement

SELECT
    v.ville_nom_reel,
    v.ville_population_2012,
    d.departement_nom
FROM villes_france_free v
INNER JOIN departement d
    ON UPPER(v.ville_departement) = UPPER(d.departement_code)
ORDER BY v.ville_population_2012 DESC
LIMIT 10;


-- EXERCICE 5
-- Nom, code et nombre de communes par departement

SELECT
    d.departement_nom,
    d.departement_code,
    COUNT(v.ville_id) AS nombre_communes
FROM departement d
LEFT JOIN villes_france_free v
    ON UPPER(v.ville_departement) = UPPER(d.departement_code)
GROUP BY d.departement_id, d.departement_nom, d.departement_code
ORDER BY nombre_communes DESC;


-- EXERCICE 6
-- Les 10 plus grands departements en superficie
-- Estimation par la somme des superficies des communes

SELECT
    d.departement_nom,
    d.departement_code,
    SUM(v.ville_surface) AS superficie_estimee
FROM departement d
INNER JOIN villes_france_free v
    ON UPPER(v.ville_departement) = UPPER(d.departement_code)
GROUP BY d.departement_id, d.departement_nom, d.departement_code
ORDER BY superficie_estimee DESC
LIMIT 10;


-- EXERCICE 7
-- Nombre de villes dont le nom commence par Saint

SELECT COUNT(*) AS nombre_villes
FROM villes_france_free
WHERE ville_nom_reel ILIKE 'Saint%';


-- EXERCICE 8
-- Les noms de villes presents plusieurs fois,
-- classes du plus frequent au moins frequent

SELECT
    ville_nom_reel,
    COUNT(*) AS nombre_occurrences
FROM villes_france_free
GROUP BY ville_nom_reel
HAVING COUNT(*) > 1
ORDER BY nombre_occurrences DESC, ville_nom_reel ASC;


-- EXERCICE 9
-- Les villes dont la superficie est superieure a la moyenne

SELECT ville_nom_reel, ville_surface
FROM villes_france_free
WHERE ville_surface > (
    SELECT AVG(ville_surface)
    FROM villes_france_free
)
ORDER BY ville_surface DESC;


-- EXERCICE 10
-- Les departements qui possedent plus de 2 millions d'habitants
-- Population calculee a partir des communes en 2012

SELECT
    d.departement_nom,
    d.departement_code,
    SUM(v.ville_population_2012) AS population_totale
FROM departement d
INNER JOIN villes_france_free v
    ON UPPER(v.ville_departement) = UPPER(d.departement_code)
GROUP BY d.departement_id, d.departement_nom, d.departement_code
HAVING SUM(v.ville_population_2012) > 2000000
ORDER BY population_totale DESC;


-- EXERCICE 11
-- Remplacer les tirets par des espaces dans les noms
-- en majuscules commencant par SAINT-

-- Verification avant modification :
SELECT ville_id, ville_nom
FROM villes_france_free
WHERE ville_nom LIKE 'SAINT-%';

-- Modification :
UPDATE villes_france_free
SET ville_nom = REPLACE(ville_nom, '-', ' ')
WHERE ville_nom LIKE 'SAINT-%';

-- Verification apres modification :
SELECT ville_id, ville_nom
FROM villes_france_free
WHERE ville_nom LIKE 'SAINT %';

