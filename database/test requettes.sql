1) Liste des noms des focaccias par ordre alphabétique croissant
But : Vérifier que toutes les focaccias sont présentes

SELECT nom FROM focaccia ORDER BY nom ASC;

Résultat attendu :
-- Américaine
-- Emmentalaccia
-- Gorgonzollaccia
-- Hawaienne
-- Mozaccia
-- Paysanne
-- Raclaccia
-- Tradizione

Résultat obtenu: 
-- Américaine
-- Emmentalaccia
-- Gorgonzollaccia
-- Hawaienne
-- Mozaccia
-- Paysanne
-- Raclaccia
-- Tradizione

-- =============================================
2) Nombre total d''ingrédients
But : Compter les ingrédients présents dans la table

SELECT COUNT(*) AS total_ingredients FROM ingredient;

Résultat attendu : 25
Résultat obtenu: 25

-- =============================================
3) Prix moyen des focaccias
But : Vérifier les prix

SELECT AVG(prix) AS prix_moyen FROM focaccia;

Résultat attendu : 10,38
Résultat obtenu: 10,37

-- =============================================
4) Liste des boissons avec leur marque, triée par nom
But : Vérifier les relations boissons ↔ marque

SELECT b.nom AS boisson, m.nom AS marque
FROM boisson b
JOIN marque m ON b.marque_id = m.id
ORDER BY b.nom ASC;

Résultat attendu : par exemple
-- 'Capri-sun' - 'Coca-cola'
-- 'Coca-cola original' - 'Coca-cola'
-- 'Coca-cola zéro' - 'Coca-cola'
-- 'Eau de source' - 'Cristalline'
-- 'Fanta citron' - 'Coca-Cola'
-- 'Fanta orange' - 'Coca-Cola'
-- 'Lipton Peach' - 'Pepsico'
-- 'Lipton zéro citron' - 'Pepsico'
-- 'Monster energy ultra blue' - 'Monster'
-- 'Monster energy ultra gold' - 'Monster'
-- 'Pepsi' - 'Pepsico'
-- 'Pepsi Max Zéro' - 'Pepsico'
Résultat obtenu:
-- 'Capri-sun' - 'Coca-cola'
-- 'Coca-cola original' - 'Coca-cola'
-- 'Coca-cola zéro' - 'Coca-cola'
-- 'Eau de source' - 'Cristalline'
-- 'Fanta citron' - 'Coca-Cola'
-- 'Fanta orange' - 'Coca-Cola'
-- 'Lipton Peach' - 'Pepsico'
-- 'Lipton zéro citron' - 'Pepsico'
-- 'Monster energy ultra blue' - 'Monster'
-- 'Monster energy ultra gold' - 'Monster'
-- 'Pepsi' - 'Pepsico'
-- 'Pepsi Max Zéro' - 'Pepsico'

-- =============================================
5) Liste des ingrédients pour une Raclaccia

SELECT i.nom AS ingredient
FROM focaccia_ingredient fi
JOIN focaccia f ON fi.focaccia_id = f.id
JOIN ingredient i ON fi.ingredient_id = i.id
WHERE f.nom = 'Raclaccia';

Résultat attendu :
-- Base Tomate, Raclette, Cresson, Ail, Champignon, Parmesan, Poivre
Résultat obtenu:
-- Ail, Base Tomate, Champignon, Cresson, Parmesan, Poivre, Raclette, 

-- =============================================
6) Nom et nombre d''ingrédients pour chaque focaccia

SELECT f.nom, COUNT(fi.ingredient_id) AS nb_ingredients
FROM focaccia f
JOIN focaccia_ingredient fi ON f.id = fi.focaccia_id
GROUP BY f.nom
ORDER BY f.nom;

Résultat attendu : chaque focaccia avec son nombre d’ingrédients
Résultat obtenu: 
-- 'Américaine' - '8'
-- 'Emmentalaccia' - '7'
-- 'Gorgonzollaccia' - '8'
-- 'Hawaienne' - '9'
-- 'Mozaccia' - '9'
-- 'Paysanne' - '12'
-- 'Raclaccia' - '7'
-- 'Tradizione' - '9'

-- =============================================
7) Nom de la focaccia qui a le plus d''ingrédients

SELECT f.nom, COUNT(fi.ingredient_id) AS nb_ingredients
FROM focaccia f
JOIN focaccia_ingredient fi ON f.id = fi.focaccia_id
GROUP BY f.nom
ORDER BY nb_ingredients DESC
LIMIT 1;

Résultat attendu :'Paysanne' - '12'
Résultat obtenu :'Paysanne' - '12'

-- =============================================
8) Liste des focaccias qui contiennent de l''ail

SELECT f.nom
FROM focaccia f
JOIN focaccia_ingredient fi ON f.id = fi.focaccia_id
JOIN ingredient i ON fi.ingredient_id = i.id
WHERE i.nom = 'Ail';

Résultat attendu : Mozaccia, Gorgonzollaccia, Raclaccia, Paysanne
Résultat obtenu : Mozaccia, Gorgonzollaccia, Raclaccia, Paysanne

-- =============================================
9) Liste des ingrédients inutilisés

SELECT i.nom
FROM ingredient i
LEFT JOIN focaccia_ingredient fi ON i.id = fi.ingredient_id
WHERE fi.ingredient_id IS NULL;

Résultat attendu : Salami, Tomate cerise
Résultat obtenu : Salami, Tomate cerise

-- =============================================
10) Liste des focaccias qui n''ont pas de champignons

SELECT f.nom
FROM focaccia f
WHERE f.id NOT IN (
    SELECT fi.focaccia_id
    FROM focaccia_ingredient fi
    JOIN ingredient i ON fi.ingredient_id = i.id
    WHERE i.nom = 'Champignon'
);

Résultat attendu : Américaine, Hawaienne
Résultat obtenu : Américaine, Hawaienne