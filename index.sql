CREATE DATABASE IF NOT EXISTS ArticleManager CHARACTER SET utf8mb4;
USE ArticleManager;

CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY ,
    nom VARCHAR(100) NOT NULL,
    descriptions VARCHAR(400) NOT NULL
);

CREATE TABLE IF NOT EXISTS articles (
    id INT AUTO_INCREMENT PRIMARY KEY ,
    reference_unique VARCHAR(50) NOT NULL,
    nom VARCHAR(100) NOT NULL,
    descriptions VARCHAR(400) NOT NULL,
    prix_unit DECIMAL(10,2) NOT NULL,
    quantite INT NOT NULL,
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    categorie_id INT NOT NULL,
    FOREIGN KEY (categorie_id) REFERENCES categories(id)
);

INSERT IGNORE INTO categories (nom , descriptions) 
Value ('Smartphones et tablettes','Téléphones mobiles, tablettes tactiles et leurs protections.'),
      ('Ordinateurs','Ordinateurs portables, de bureau et périphériques de stockage.'),
      ('Audio','Casques, écouteurs et enceintes.'),
      ('Accessoires','Chargeurs, câbles, batteries externes et supports.'),
      ('Maison connectée','Caméras, ampoules et prises intelligentes.');

INSERT IGNORE INTO articles (reference_unique ,nom , descriptions ,prix_unit , quantite, categorie_id) VALUE 
('SMA_0001', 'Smartphone 6.7','Écran AMOLED 120 Hz double capteur photo 5G.',3490.00 , 34, 12),
('SMA_0002', 'Tablette 10.5','Écran Full HD Wi-Fi batterie 8 000 mAh.', 1990.00 , 18, 13),
('SMA_0003', 'Coque de protection','Coque antichoc en silicone bords surélevés.', 89.00 , 150, 14),
('ORD_0001', 'Ordinateur portable','Processeur 8 cœurs 16 Go de RAM SSD 512 Go.',6490.00, 12 , 12),
('ORD_0002', 'Souris sans fil','Capteur optique 1600 dpi, connexion 2,4 GHz.',149.00, 85 , 12),
('ORD_0003', 'Disque SSD ','Port USB-C, vitesse de lecture jusqu à 1 000 Mo/s.'	,1090.00, 7 , 12),
('AUD_0001', 'Casque Bluetooth','Autonomie 30 h, micro intégré, pliable.',890.00, 26 , 13),
('AUD_0002', 'Écouteurs sans fill' ,'Boîtier de charge, résistance à l eau IPX4.',450.00 ,0 , 13),
('AUD_0003', 'Enceinte portable','Son 360°, autonomie 12 h, IP67.',560.00 ,41 , 13),
('ACC_0001', 'Chargeur rapide','Deux ports, compatible ordinateurs et téléphones.',	249.00,	120 , 13),
('ACC_0002', 'Batterie externe','Deux sorties USB, charge rapide 23,5 W.',	329.00, 0 , 13),
('ACC_0003', 'Câble USB-C vers','Tressé, charge jusqu à 100 W.',79.00,200 ,13),
('MAI_0001', 'Caméra de surveillance','Full HD, vision nocturne, détection de mouvement.',420.00, 22 , 14),
('MAI_0002', 'Ampoule connectée RVB','E27, 9 W, pilotable depuis l application.',129.00,64 ,14),
('SMA_0004', 'Stylet tactile ','Pointe fine, charge USB-C, rejet de la paume.', 199.00 ,48 ,14),
('ORD_0004', 'Clavier mécanique','Disposition AZERTY, rétroéclairé, batterie 40 h.', 590.00 , 29 , 12),
('ORD_0005', 'Écran 27 Full HD','Dalle IPS 75 Hz, entrées HDMI et DisplayPort.'	, 1790.00 ,5 ,12),
('AUD_0004', 'Barre de son 2.1'	,'Caisson de basses sans fil, Bluetooth et HDMI ARC.', 1290.00,14 , 13),    
('ACC_0004', 'Support d ordinateur','Aluminium réglable en hauteur, pliable.',219.00 ,37,14),
('MAI_0003', 'Prise connectée Wi-Fi ','Mesure de consommation, programmation horaire.',99.00 ,88 ,13)

-- CRUD DE CATEGORIES

INSERT INTO categories(nom , descriptions) Value
    ('Photo et vidéo', 'Caméras d’action, appareils photo et accessoires de prise de vue.')

SELECT * FROM categories WHERE id = 12;
SELECT categories.* , articles.* as article FROM categories INNER JOIN articles ON categories.id = articles.categorie_id
UPDATE categories SET nom= 'Informatique' , descriptions ='Ordinateurs portables, écrans, claviers, souris et solutions de stockage.' WHERE id = 13 ;
DELETE FROM categories WHERE id NOT IN (SELECT categorie_id from articles);

-- CRUD D'ARTICLE 
INSERT INTO articles(reference_unique ,nom , descriptions ,prix_unit , quantite, categorie_id) VALUE
('AUD_0005','Microphone USB ','Directivité cardioide filtre anti-pop branchement direct USB.',480.00,23, 14)
SELECT * FROM articles WHERE id = 42
UPDATE articles SET prix_unit = 400.00 , quantite = 24 , categorie_id= 14 WHERE id = 46 ;
DELETE FROM articles WHERE id = 78;

-- REQUETES DE CONSULTATION DES DONNEES
-- 1
SELECT articles.* , categories.nom  FROM articles INNER JOIN categories ON articles.categorie_id  = categories.id  ;

-- 2
SELECT * FROM articles WHERE articles.categorie_id = 14;

-- 3
SELECT * FROM articles WHERE 100 < articles.prix_unit < 500;

-- 4
SELECT * FROM articles WHERE articles.quantite = 0;

-- 5
SELECT * FROM articles WHERE articles.nom = "Ordinateur portable";

-- 6
SELECT * FROM articles ORDER BY prix_unit DESC LIMIT 5

-- 7
SELECT categories.*,count(articles.nom) AS total FROM categories INNER JOIN articles ON articles.categorie_id = categories.id GROUP BY id ;

-- 8
SELECT categories.* , AVG(articles.prix_unit) AS moyenne FROM categories JOIN articles ON articles.categorie_id = categories.id   GROUP BY categories.id;

-- 9
SELECT categories.* , AVG(articles.prix_unit*articles.quantite) AS moyenne FROM categories JOIN articles ON articles.categorie_id = categories.id   GROUP BY categories.id;


-- 10
SELECT articles.* , categories.*  FROM categories INNER JOIN articles ON articles.categorie_id = categories.id and articles.quantite > 3 ;













