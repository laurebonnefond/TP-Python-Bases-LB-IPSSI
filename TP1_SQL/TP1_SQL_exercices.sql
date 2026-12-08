-- Exercice 1 : Afficher le nom, la ville et le grade
-- des clients habitant à New York.

SELECT cust_name, city, grade
FROM customer
WHERE city = 'New York';