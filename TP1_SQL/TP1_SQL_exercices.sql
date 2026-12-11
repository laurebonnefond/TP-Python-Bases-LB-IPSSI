
-- =====================================
-- TP1 SQL : ENONCE OFFICIEL
-- =====================================

-- EXERCICE 1
-- Vendeurs de Paris ou de Rome
SELECT salesman_id, name, city, commission
FROM salesman
WHERE city IN ('Paris', 'Rome');


--EXERCICE2
--sélectionner les commandes comprises entre 500 et 4 000 (les valeurs de début et de fin sont incluses).
--Exclure les commandes pour les montants 948,50 et 1983,43.

SELECT ord_no, purch_amt, ord_date, customer_id, salesman_id
FROM orders
WHERE purch_amt BETWEEN 500 AND 4000
  AND purch_amt NOT IN (948.50, 1983.43);



  -- EXERCICE 3
-- Trouver les clients dont le vendeur habite dans une ville différente
-- et dont la commission est supérieure à 12 %

SELECT
    customer.cust_name AS nom_client,
    customer.city AS ville_client,
    salesman.name AS vendeur,
    salesman.city AS ville_vendeur,
    salesman.commission
FROM customer
INNER JOIN salesman
    ON customer.salesman_id = salesman.salesman_id
WHERE customer.city != salesman.city
  AND salesman.commission > 0.12;


-- EXERCICE 4 : Détails d'une commande
-- Jointure de trois tables : orders, customer et salesman

SELECT
    orders.ord_no,
    orders.ord_date,
    orders.purch_amt,
    customer.cust_name AS nom_client,
    customer.grade,
    salesman.name AS nom_vendeur,
    salesman.commission

FROM orders

INNER JOIN customer
    ON orders.customer_id = customer.customer_id

INNER JOIN salesman
    ON orders.salesman_id = salesman.salesman_id;


-- EXERCICE 5 : jointure des trois tables
-- USING fusionne les colonnes identifiantes communes.
-- Les deux villes sont distinctes : client et vendeur.

SELECT
    salesman_id, customer_id, ord_no, purch_amt, ord_date,
    customer.cust_name, customer.city AS ville_client,
    customer.grade, salesman.name AS vendeur,
    salesman.city AS ville_vendeur, salesman.commission
FROM orders
JOIN customer USING (customer_id, salesman_id)
JOIN salesman USING (salesman_id);

-- EXERCICE 6 : rapport des commandes par date

SELECT
    c.cust_name,
    c.city,
    o.ord_no,
    o.ord_date,
    o.purch_amt
FROM customer AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
ORDER BY o.ord_date ASC;

-- Verification : clients sans commande
-- Resultat observe dans pgAdmin : 0 ligne.

SELECT c.cust_name
FROM customer AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.ord_no IS NULL;

-- =====================================
-- Exercices non officiels
-- =====================================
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
