CREATE DATABASE ArticleManager CHARACTER SET utf8mb4;
USE ArticleManager;

CREATE TABLE categories(
    id INT AUTO_INCREMENT PRIMARY KEY ,
    nom VARCHAR(100) NOT NULL,
    description VARCHAR(400) NOT NULL ,
);

CREATE TABLE articles (
    id INT AUTO_INCREMENT PRIMARY KEY ,
    reference_unique VARCHAR(50) NOT NULL,
    nom VARCHAR(100) NOT NULL,
    description VARCHAR(400) NOT NULL,
    prix_unit DECIMAL(10,2) NOT NULL,
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    categorie_id INT NOT NULL,
    FOREIGN KEY (categorie_id) REFERENCES categories(id)
);

INSERT INTO categorie (nom , description) 
Value ('Smartphones et tablettes','Téléphones mobiles, tablettes tactiles et leurs protections.'),
      ('Ordinateurs','Ordinateurs portables, de bureau et périphériques de stockage.'),
      ('Audio','Casques, écouteurs et enceintes.'),
      ('Accessoires','Chargeurs, câbles, batteries externes et supports.'),
      ('Maison connectée','Caméras, ampoules et prises intelligentes.');

INSERT INTO articles (reference_unique ,nom , description ,prix_unit , quantite, date_creation, categorie_id) VALUE 
('SMA-0001', 'Smartphone 6.7″ 128 Go', 'Écran AMOLED 120 Hz double capteur photo 5G.',3490.00 , 34 , CURRENT_TIMESTAMP , 'Smartphones et tablettes')
('SMA-0002', 'Tablette 10.5″ 64 Go', 'Écran Full HD Wi-Fi batterie 8 000 mAh.', 1990.00 , 18 , CURRENT_TIMESTAMP , 'Smartphones et tablettes')
('SMA-0003', 'Coque de protection 6.7″' , 'Coque antichoc en silicone bords surélevés.', 89.00 , 150 , CURRENT_TIMESTAMP , 'Smartphones et tablettes')
('ORD-0001', 'Ordinateur portable 15.6″', 'Processeur 8 cœurs 16 Go de RAM SSD 512 Go.',6490.00, 12 ,CURRENT_TIMESTAMP	,'Ordinateurs')
('ORD-0002', 'Souris sans fil ergonomique', 'Capteur optique 1600 dpi, connexion 2,4 GHz.',149.00,85,CURRENT_TIMESTAMP,'Ordinateurs')
('ORD-0003', 'Disque SSD externe 1 To'	,'Port USB-C, vitesse de lecture jusqu’à 1 000 Mo/s.'	,1090.00,'Stock bas 7',CURRENT_TIMESTAMP	,'Ordinateurs')
('AUD-0001', 'Casque Bluetooth à réduction de bruit' , 'Autonomie 30 h, micro intégré, pliable.',890.00,26,CURRENT_TIMESTAMP	'Audio')
('AUD-0002', 'Écouteurs sans fil' ,	'Boîtier de charge, résistance à l’eau IPX4.',450.00 ,'Rupture 0',CURRENT_TIMESTAMP	'Audio')
('AUD-0003', 'Enceinte portable étanche', 'Son 360°, autonomie 12 h, IP67.',560.00 ,41,CURRENT_TIMESTAMP	'Audio')
('ACC-0001', 'Chargeur rapide USB-C 65 W', 'Deux ports, compatible ordinateurs et téléphones.',	249.00,	120,CURRENT_TIMESTAMP	,'Accessoires')
('ACC-0002', 'Batterie externe 20 000 mAh', 'Deux sorties USB, charge rapide 22,5 W.',	329.00,	'Stock bas 9',CURRENT_TIMESTAMP	,'Accessoires')
('ACC-0003', 'Câble USB-C vers USB-C 2 m', 'Tressé, charge jusqu’à 100 W.',	79.00,	200,CURRENT_TIMESTAMP	,'Accessoires')
('MAI-0001', 'Caméra de surveillance Wi-Fi', 'Full HD, vision nocturne, détection de mouvement.',	420.00,	22,CURRENT_TIMESTAMP,'Maison connectée')
('MAI-0002', 'Ampoule connectée RVB', 'E27, 9 W, pilotable depuis l’application.',	129.00,	64,CURRENT_TIMESTAMP,'Maison connectée' )  


