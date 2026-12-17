-- ============================================================================
--  Vokatra.mg — jeu de données de démonstration
--  À exécuter APRÈS schema.sql, connecté à la base vokatra.
-- ============================================================================

--Table_users
insert into users(first_name,last_name,gender,birthdate,user_name,mail,password,phone,address,state) values('john','doe', 'm', '1993-03-20', 'doe', 'johndoe@gmail.com', 'pbkdf2$120000$Lj688EwzrtTHTjyeO+ZskQ==$soNYiNq5/j0dDQK8DvPIyWLnrqjm7ZlTc9hV92317GE=', '0322234567','talatamaty-1TA',0);

--Table_category:

INSERT INTO category(category_name) VALUES('fruit');
INSERT INTO category(category_name) VALUES('vegetable');
INSERT INTO category(category_name) VALUES('legumineuse');
INSERT INTO category(category_name) VALUES('oleagineux');


--Table_product:

--// categorie fruits //

INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Banana','2600','https://images.pexels.com/photos/2238309/pexels-photo-2238309.jpeg?auto=compress&cs=tinysrgb&w=600',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Orange','2000','https://img.freepik.com/photos-gratuite/tranches-oranges-entieres_144627-3983.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Avocado','4000','https://static.scientificamerican.com/blogs/cache/file/F60B8563-5116-4C40-8838BB8099345BBC_source.jpg?w=590&h=800&6A210D55-8714-4F69-88C081B641FADB92',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Strawberry','10000','https://images.pexels.com/photos/1788912/pexels-photo-1788912.jpeg?auto=compress&cs=tinysrgb&w=600',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Lemon','6000','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGvMvfZOT6AYtPqvf5T0SCCufKoe6N0f5Oaw&usqp=CAU',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Apple','2500','https://images.pexels.com/photos/102104/pexels-photo-102104.jpeg?auto=compress&cs=tinysrgb&w=600',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Mango','8000','https://images.pexels.com/photos/7156058/pexels-photo-7156058.jpeg?auto=compress&cs=tinysrgb&w=600',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Watermelon','4000','https://images.pexels.com/photos/2894205/pexels-photo-2894205.jpeg?auto=compress&cs=tinysrgb&w=600',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Papaya','4000','https://images.pexels.com/photos/5945725/pexels-photo-5945725.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Pineapple','3000','https://images.pexels.com/photos/2469772/pexels-photo-2469772.jpeg?auto=compress&cs=tinysrgb&w=600',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Grape','6000','https://images.pexels.com/photos/4941582/pexels-photo-4941582.jpeg?auto=compress&cs=tinysrgb&w=600',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Passion fruit','2500','https://img.freepik.com/photos-gratuite/mango-smoothie-aux-fruits-passion-ingredients-frais_1205-1929.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Pear','2800','https://images.pexels.com/photos/2095571/pexels-photo-2095571.jpeg?auto=compress&cs=tinysrgb&w=600',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Guava','2500','https://images.pexels.com/photos/2351813/pexels-photo-2351813.jpeg?auto=compress&cs=tinysrgb&w=600',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Litchi','2000','https://img.freepik.com/photos-gratuite/fruit-litchi-rouge-place-dans-panier_1150-13756.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Peach','2000','https://images.pexels.com/photos/1268122/pexels-photo-1268122.jpeg?auto=compress&cs=tinysrgb&w=600',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Grapefruit','6000','https://img.freepik.com/photos-gratuite/grain-raisin_74190-1201.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Corossol','3800','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRiCC4kDSYGq8eg0Rc1DU0m-Xem9-jz7OcoQFvTeHS0aZD4k6IaFiwoLc65lICTHd5HqZA&usqp=CAU',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Combava','5000','https://img.freepik.com/photos-gratuite/fleurs-bergamote-combava-bergamote-bergamote-plante-medicinale-aux-nombreux-bienfaits_192913-1201.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Tamarind','2800','https://img.freepik.com/photos-gratuite/fruits-frais-tamarin-tamarindus-indica-date-indienne-sweet-tamarins-murs-fond-bois-blanc_106745-886.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Coco','4800','https://img.freepik.com/photos-gratuite/noix-coco-table_144627-22198.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Tomatoe','2400','https://images.pexels.com/photos/1327838/pexels-photo-1327838.jpeg?auto=compress&cs=tinysrgb&w=600',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Ginger','2800','https://img.freepik.com/photos-gratuite/gingembre-doux-amer_144627-12044.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Pok pok','12000','https://images.pexels.com/photos/5015351/pexels-photo-5015351.jpeg?auto=compress&cs=tinysrgb&w=600',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (1,'Starfruit','3800','https://img.freepik.com/vecteurs-libre/carambole-isole-vecteur-realistecarambole-exotique-fruit-tranche_1268-18122.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',24);



--// categorie vegetable //

INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Carrot','2000','https://img.freepik.com/photos-gratuite/carottes-bebe_1339-7954.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Potato','2000','https://images.pexels.com/photos/144248/potatoes-vegetables-erdfrucht-bio-144248.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Onion','2500','https://img.freepik.com/photos-gratuite/oignons-crus-surfaceblanche_144627-45173.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Pepper','2300','https://images.pexels.com/photos/1843385/pexels-photo-1843385.jpeg?auto=compress&cs=tinysrgb&w=600',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Leek','2100','https://img.freepik.com/photos-gratuite/bouquet-legumes-poireau-fraisdans-caisse-au-marche_23-2148209763.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Cabbage','3100','https://images.pexels.com/photos/134877/pexels-photo-134877.jpeg?auto=compress&cs=tinysrgb&w=600',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Garlic','2600','https://img.freepik.com/photos-gratuite/ail-table_144627-10613.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Radish','2000','https://img.freepik.com/photos-gratuite/vue-aerienne-radis-frais-fondblanc_53876-14077.jpg?size=338&ext=jpg&ga=GA1.2.637751757.1642757555',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Cucumber','2300','https://images.pexels.com/photos/2329440/pexels-photo-2329440.jpeg?auto=compress&cs=tinysrgb&w=600',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Zucchini','2700','https://img.freepik.com/photos-gratuite/courgettes-fraiches_1339-1504.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Broccoli','2000','https://img.freepik.com/photos-gratuite/delicieux-brocoli_144627-6093.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Pumpkin','3000','https://img.freepik.com/photos-gratuite/courge-creole-argentinecommunement-appelee-tetsukabuto-japonaise_181624-43277.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Lettuce','2000','https://images.pexels.com/photos/2893639/pexels-photo-2893639.jpeg?auto=compress&cs=tinysrgb&w=600',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Eggplant','3100','https://images.pexels.com/photos/5187379/pexels-photo-5187379.jpeg?auto=compress&cs=tinysrgb&w=600',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Turnip','3200','https://images.pexels.com/photos/11663126/pexels-photo-11663126.jpeg?auto=compress&cs=tinysrgb&w=600',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Spinach','2500','https://img.freepik.com/photos-gratuite/epinards-table_144627-20711.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Beet','3500','https://img.freepik.com/photos-gratuite/betterave-isolee-fondblanc_62856-165.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Capsicum','2800','https://images.pexels.com/photos/1374651/pexels-photo-1374651.jpeg?auto=compress&cs=tinysrgb&w=600',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Corn','1900','https://img.freepik.com/photos-gratuite/epi-ete-agriculture-douce-or_1339-68.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Cassava','2800','https://images.pexels.com/photos/7543155/pexels-photo-7543155.jpeg?auto=compress&cs=tinysrgb&w=600',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Parsley','2400','https://img.freepik.com/photos-gratuite/persil-frais-isole_144627-30012.jpg?size=626&ext=jpg&ga=GA1.2.637751757.1642757555',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Rice','2300','https://img.freepik.com/photos-gratuite/gros-plan-riz-blanc-texture_53876-30443.jpg?size=626&ext=jpg&ga=GA1.2.100231820.1617780795',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Cauliflower','3600','https://img.freepik.com/photos-gratuite/gros-plan-chou-fleur-mur-isoleblanc_171337-11116.jpg?w=740&t=st=1656655138~exp=1656655738~hmac=f5ddb547c2cbc6ec9c8c427ec4916dd340f11915fa8f3ba63cef4e68947ba97c',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (2,'Chayote','2600','https://img.freepik.com/photos-gratuite/chayotte-table-bois_58702-2041.jpg?w=740&t=st=1656655109~exp=1656655709~hmac=4dfcca4bcaed19ec38e8e73e73deb9e2c7b2fe31ca40457462064f52f52ee4ce',24);

--// categorie legumineuse //

INSERT INTO product (id_category,product_name,price,picture,stock) values (3,'Lens','3100','https://img.freepik.com/photos-gratuite/lentilles-pardina_1368-8865.jpg?size=626&ext=jpg&ga=GA1.2.1368270754.1656488045',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (3,'Bean','3500','https://img.freepik.com/photos-gratuite/haricots-blancs_176474-1653.jpg?size=626&ext=jpg&ga=GA1.2.1368270754.1656488045',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (3,'Pea','2800','https://as2.ftcdn.net/v2/jpg/00/14/90/29/1000_F_14902911_p5hMjtuEuRI8Leb3w2g36bis1BV4DDmt.jpg',24);
INSERT INTO product (id_category,product_name,price,picture,stock) values (3,'Mung bean','2800','https://t3.ftcdn.net/jpg/00/82/69/22/240_F_82692233_mikqxXlBdkzjt2J9kVX9DzorAeVWedQH.jpg',30);
INSERT INTO product (id_category,product_name,price,picture,stock) values (3,'Pistachio','3100','https://images.pexels.com/photos/7412090/pexels-photo-7412090.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',24);

--// categorie oleagineux //

INSERT INTO product (id_category,product_name,price,picture,stock) values (4,'Peanut','3500','https://commons.wikimedia.org/wiki/Special:FilePath/Peanuts.jpg?width=600',20);
INSERT INTO product (id_category,product_name,price,picture,stock) values (4,'Sesame','4200','https://commons.wikimedia.org/wiki/Special:FilePath/Sesame_seeds.JPG?width=600',18);
INSERT INTO product (id_category,product_name,price,picture,stock) values (4,'Sunflower seeds','5000','https://commons.wikimedia.org/wiki/Special:FilePath/Sunflower_seeds.jpg?width=600',15);
INSERT INTO product (id_category,product_name,price,picture,stock) values (4,'Pumpkin seeds','4800','https://commons.wikimedia.org/wiki/Special:FilePath/Pumpkin_seeds.jpg?width=600',16);
INSERT INTO product (id_category,product_name,price,picture,stock) values (4,'Cashew','12000','https://commons.wikimedia.org/wiki/Special:FilePath/Cashews.jpg?width=600',12);

--// product  info 

--/leguminous
insert into product_info(id_product,description,calories,cholesterol,protein) values(50,'A dicotyledonous plant species belonging to the family Fabaceae', 116,0,9);
insert into product_info(id_product,description,calories,cholesterol,protein) values(51,'One of several generation of the flowering plant family Fabaceae', 347,0,21);
insert into product_info(id_product,description,calories,cholesterol,protein) values(52,'A plant of the legume family', 81,0,5);
insert into product_info(id_product,description,calories,cholesterol,protein) values(53,'A dicotyledonous plant species belonging to the family Fabaceae', 116,0,9);
insert into product_info(id_product,description,calories,cholesterol,protein) values(54,'A shrub of 3 to 10 meters, of the family Anacardiaceae', 562,0,20);

--//fruits
insert into product_info(id_product,description,calories,cholesterol,protein) values(1,'A curved, yellow fruit with a thick skin', 72,0,1);
insert into product_info(id_product,description,calories,cholesterol,protein) values(2,'Orange fruit(Citrus sinensis L) of the family Rutaceae', 47,0,0.9);
insert into product_info(id_product,description,calories,cholesterol,protein) values(4,'A species of fruit tree of the family Lauraceae', 81,0,5);
insert into product_info(id_product,description,calories,cholesterol,protein) values(3,'A small red fruit which is soft and juicy and has tiny yellow seeds on its skin', 33,0,0.7);
insert into product_info(id_product,description,calories,cholesterol,protein) values(5,'Small tree or spreading bush of the rue family (Rutaceae) and its edible fruit', 29,0,1.1);


--//vegetables
insert into product_info(id_product,description,calories,cholesterol,protein) values(26,'A biennial plant of the Apiaceae family that produces an edible taproot', 41,0,0.9);
insert into product_info(id_product,description,calories,cholesterol,protein) values(27,'A tuber, round or oval of plant Solanum tuberosum', 77,0,21);
insert into product_info(id_product,description,calories,cholesterol,protein) values(28,'An herbaceous biennial in the family des Liliaceae grown for its edible bulb', 40,0,1.1);
insert into product_info(id_product,description,calories,cholesterol,protein) values(29,'A vine of the Piperaceae family native to the coast of Malabar', 43,0,1.9);
insert into product_info(id_product,description,calories,cholesterol,protein) values(30,'A vegetable, a cultivar of Allium ampeloprasum', 61,0,1.5);

--//oleagineux
insert into product_info(id_product,description,calories,cholesterol,protein) values(55,'The edible seed of the peanut plant, rich in healthy fats and plant protein', 567,0,25.8);
insert into product_info(id_product,description,calories,cholesterol,protein) values(56,'Tiny oil-rich seeds used whole or as tahini and sesame oil', 573,0,17.7);
insert into product_info(id_product,description,calories,cholesterol,protein) values(57,'Edible seeds of the sunflower, eaten raw or roasted', 584,0,20.8);
insert into product_info(id_product,description,calories,cholesterol,protein) values(58,'Flat green seeds of the pumpkin, valued for their magnesium and zinc', 559,0,30.2);
insert into product_info(id_product,description,calories,cholesterol,protein) values(59,'Kidney-shaped nuts of the cashew tree, eaten roasted', 553,0,18.2);

-- ----------------------------------------------------------------------------
-- « Le saviez-vous ? »
-- ----------------------------------------------------------------------------
INSERT INTO facts (facts) VALUES
  ('Bananas are low in calories and have no fat, no sodium, and no cholesterol.'),
  ('Tomatoes are very high in the carotenoid Lycopene; eating foods with carotenoids can lower your risk of cancer.'),
  ('Peas are a sweet, starchy vegetable. They contain 134 calories per cooked cup and are rich in vitamins A, C and K.');
