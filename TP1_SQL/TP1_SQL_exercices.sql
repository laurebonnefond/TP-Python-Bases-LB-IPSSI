-- Exercice 1 : Afficher le nom, la ville et le grade
-- des clients habitant à New York.

SELECT cust_name, city, grade
FROM customer
WHERE city = 'New York';


-- EXERCICE 2
-- Afficher le nom, la ville et le grade
-- des clients ayant un grade supérieur ou égal à 200.
-- Trier les résultats par grade décroissant.

SELECT cust_name, city,grade
FROM customer
WHERE grade >=200
ORDER BY grade DESC;


--Exercice 3
--Le nombre total de commande?
--Le montant total des commande?
--Le montant moyen d'une commande?

SELECT 
	COUNT(ord_no) AS nb_total,
	SUM (purch_amt) AS montant_total,
	AVG(purch_amt) AS moyenne_commande
FROM orders;


--Exercice 4 : GROUP BY
--Consigne : Afficher le montant total des commandes pour chaque client (customer_id),
--à partir de la table orders

SELECT customer_id,
       SUM(purch_amt) AS montant_total
FROM orders
GROUP BY customer_id;
