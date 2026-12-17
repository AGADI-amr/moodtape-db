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
SELECT * FROM morceaux ORDER BY datte_ajout desc LIMIT 10;

-- niveau 4 : 
SELECT COUNT(*) AS total FROM morceaux ;
SELECT ROUND(AVG(duree_en_secondes),2) AS duree_moyenne_en_sec FROM morceaux;
SELECT ROUND(AVG(duree_en_secondes)/60,2) AS duree_moyenne_en_min FROM morceaux;
SELECT MAX(duree_en_secondes) AS duree_max , MIN(duree_en_secondes) AS duree_min FROM morceaux;
SELECT SUM(nb_ecoutes) AS total_ecoutes FROM morceaux;
SELECT SUM(duree_en_secondes)/60 AS duree_total FROM morceaux;
SELECT COUNT(*) FROM morceaux WHERE playlist_id = 5;
-- niveau 5 :
SELECT genre ,COUNT(*) AS nb_morceaux FROM morceaux GROUP BY genre;
SELECT artiste,SUM(nb_ecoutes) AS nb_ecoutes FROM morceaux GROUP BY artiste ORDER BY nb_ecoutes DESC ;
SELECT genre,COUNT(*) AS nb_genre_morceaux FROM morceaux GROUP BY genre HAVING COUNT(*) >= 3;
SELECT playlist_id, COUNT(*) as nb_morceaux FROM morceaux GROUP BY playlist_id; 
SELECT playlist_id, COUNT(*) as nb_morceaux FROM morceaux GROUP BY playlist_id HAVING nb_morceaux >= 5;
