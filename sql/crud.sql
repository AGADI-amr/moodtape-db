INSERT INTO morceaux (titre,artiste,genre,duree_en_secondes,annee_de_sortie,nb_ecoutes,date_ajout,playlist_id)
VALUES ('Les Échos de la Nuit','solene Vaseur', 'POP', 360, 2025, 83420,'2026-08-23',6);

SELECT identifiant,nb_ecoutes FROM morceaux WHERE identifiant = 9;

UPDATE morceaux
SET nb_ecoutes = nb_ecoutes + 1
WHERE identifiant = 9;

SELECT identifiant,titre,nb_ecoutes FROM morceaux WHERE identifiant = 15;

DELETE FROM morceaux 
  WHERE identifiant = 15;
