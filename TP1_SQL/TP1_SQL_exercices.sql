-- EXERCICE 2
-- Afficher le nom, la ville et le grade
-- des clients ayant un grade supérieur ou égal à 200.
-- Trier les résultats par grade décroissant.

SELECT cust_name, city,grade
FROM customer
WHERE grade >=200
ORDER BY grade DESC;