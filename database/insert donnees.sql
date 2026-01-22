-- insertion d'un client
INSERT INTO client (nom, email, code_postal) VALUES
('Twilight Sparkle', 'twiliS@example.com', 75001);

--insertion des marques
INSERT INTO marque (id, nom) VALUES
(1, 'Coca-cola'),
(2, 'Cristalline'),
(3, 'Monster'),
(4, 'Pepsico');

-- insertion des boissons
INSERT INTO boisson (id, nom, prix, marque_id) VALUES
(1, 'Coca-cola zéro', 2.50, 1),
(2, 'Coca-cola original', 2.50, 1),
(3, 'Fanta citron', 2.50, 1),
(4, 'Fanta orange', 2.50, 1),
(5, 'Capri-sun', 2.50, 1),
(6, 'Pepsi', 2.40, 4),
(7, 'Pepsi Max Zéro', 2.40, 4),
(8, 'Lipton zéro citron', 2.50, 4),
(9, 'Lipton Peach', 2.50, 4),
(10, 'Monster energy ultra gold', 3.00, 3),
(11, 'Monster energy ultra blue', 3.00, 3),
(12, 'Eau de source', 1.50, 2);

--insertion des focaccias
INSERT INTO focaccia (id, nom, prix) VALUES
(1, 'Mozaccia', 9.80),
(2, 'Gorgonzollaccia', 10.80),
(3, 'Raclaccia', 8.90),
(4, 'Emmentalaccia', 9.80),
(5, 'Tradizione', 8.90),
(6, 'Hawaienne', 11.20),
(7, 'Américaine', 10.80),
(8, 'Paysanne', 12.80);

--insertion des ingrédients
INSERT INTO ingredient (nom) VALUES
('Ail'),
('Ananas'),
('Artichaut'),
('Bacon'),
('Base Tomate'),
('Base crème'),
('Champignon'),
('Chevre'),
('Cresson'),
('Emmental'),
('Gorgonzola'),
('Jambon cuit'),
('Jambon fumé'),
('Oeuf'),
('Oignon'),
('Olive noire'),
('Olive verte'),
('Parmesan'),
('Piment'),
('Poivre'),
('Pomme de terre'),
('Raclette'),
('Salami'),
('Tomate cerise'),
('Mozarella');

--insertion lisaison focaccia<->ingredient
INSERT INTO focaccia_ingredient (focaccia_id, ingredient_id, quantite) VALUES
-- Mozaccia
(1, 5, 200),  
(1, 25, 50), 
(1, 9, 20),  
(1, 13, 80), 
(1, 1, 2),   
(1, 3, 20),   
(1, 7, 40),  
(1, 18, 50),  
(1, 16, 20),  

-- Gorgonzollaccia
(2, 5, 200),  
(2, 11, 50),  
(2, 9, 20),   
(2, 1, 2),    
(2, 7, 40),  
(2, 18, 50),  
(2, 20, 2),   
(2, 16, 20),  

-- Raclaccia
(3, 5, 200),  
(3, 22, 50),  
(3, 9, 20),   
(3, 1, 2),    
(3, 7, 40),   
(3, 18, 50),
(3, 20, 1),  

-- Emmentalaccia
(4, 6, 200), 
(4, 10, 50),  
(4, 9, 20),   
(4, 7, 40),   
(4, 18, 50), 
(4, 20, 1),   
(4, 15, 20),  

-- Tradizione
(5, 5, 200),  
(5, 25, 50), 
(5, 9, 20),   
(5, 12, 80),  
(5, 7, 40),  
(5, 18, 50),  
(5, 20, 1),   
(5, 16, 10),  
(5, 17, 10),  

-- Hawaienne
(6, 5, 200),  
(6, 25, 50),  
(6, 9, 20),   
(6, 4, 80),   
(6, 2, 40),   
(6, 19, 2),  
(6, 18, 50), 
(6, 20, 1),   
(6, 16, 20),  

-- Américaine
(7, 5, 200),  
(7, 25, 50),  
(7, 9, 20),  
(7, 4, 80),   
(7, 21, 40),  
(7, 18, 50),  
(7, 20, 1),   
(7, 16, 20),  

-- Paysanne
(8, 6, 200),  
(8, 8, 50),   
(8, 9, 20),   
(8, 21, 80), 
(8, 13, 80),  
(8, 1, 2),    
(8, 3, 20),   
(8, 7, 40),   
(8, 18, 50),  
(8, 20, 1),  
(8, 16, 20),  
(8, 14, 50);  

--insertion des menus
INSERT INTO menu (nom, prix) VALUES
('Menu Classique', 12.50),
('Menu Veggie', 11.00),
('Menu Gourmand', 14.00),
('Menu Hawaï', 13.50),
('Menu Paysan', 15.00);

--insertion lisaison menu<->focaccia
INSERT INTO menu_focaccia (menu_id, focaccia_id) VALUES
(1, 1),  
(1, 2), 
(2, 3),  
(3, 4),  
(3, 5),  
(4, 6),  
(5, 8);  

--insertion liaison menu<->boisson
INSERT INTO menu_boisson (menu_id, boisson_id) VALUES
(1, 1),  
(2, 2), 
(3, 3),  
(4, 1),  
(5, 2);  

--insertion liaison menu<->client
INSERT INTO menu_client (menu_id, client_id, date_achat) VALUES
(1, 1, '2026-01-20');
