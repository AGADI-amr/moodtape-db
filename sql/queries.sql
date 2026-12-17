-- niveau 1:
SELECT * FROM morceaux; 
SELECT titre,artiste FROM morceaux;
SELECT nom,mood FROM playlists;
SELECT DISTINCT genre FROM morceaux;

-- niveau 2 :
SELECT * FROM morceaux WHERE genre = 'rap';
SELECT * FROM morceaux WHERE artiste = 'alice dupart';
SELECT * FROM morceaux WHERE duree_en_secondes > 240;
SELECT * FROM morceaux WHERE annee_de_sortie BETWEEN 2020 AND 2024;
SELECT titre FROM morceaux WHERE titre LIKE '%nuit%';
SELECT * FROM morceaux WHERE genre IN ('Rai','gnawa','chaabi');

-- insertion d'un playlist pour que
-- la requete suivant sa marche
INSERT INTO playlists (nom,pseudo_du_createur,mood,public,date_de_creation)
VALUES ('study tunes','agadi','study',0,DEFAULT);
-- la requete :
SELECT * FROM playlists WHERE mood = 'study' AND public = 0;

-- niveau 3 :
SELECT * FROM morceaux ORDER BY annee_de_sortie DESC ;
SELECT * FROM morceaux ORDER BY nb_ecoutes DESC LIMIT 5;
SELECT * FROM morceaux ORDER BY duree_en_secondes LIMIT 3;
SELECT * FROM morceaux ORDER BY genre;
SELECT * FROM morceaux ORDER BY titre;
SELECT * FROM morceaux ORDER BY date_ajout desc LIMIT 10;
