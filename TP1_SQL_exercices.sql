--Exercice 4 : GROUP BY
--Consigne : Afficher le montant total des commandes pour chaque client (customer_id),
--à partir de la table orders

SELECT customer_id,
       SUM(purch_amt) AS montant_total
FROM orders
GROUP BY customer_id;