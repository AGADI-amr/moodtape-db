SELECT morceaux.titre, playlists.mood FROM morceaux INNER JOIN playlists ON playlists.identifiant = morceaux.playlist_id ;

SELECT playlists.nom , SUM(morceaux.duree_en_secondes) AS duree_total FROM playlists
INNER JOIN morceaux ON playlists.identifiant = morceaux.playlist_id GROUP BY playlists.nom;

SELECT playlists.identifiant, playlists.nom,COUNT(morceaux.identifiant) AS nb_morceaux FROM playlists 
LEFT JOIN morceaux ON playlists.identifiant = morceaux.playlist_id  GROUP BY playlists.identifiant HAVING nb_morceaux = 0 ;

SELECT playlists.mood,COUNT(morceaux.id) AS nb_morceaux FROM playlists
LEFT JOIN morceaux ON playlists.identifiant = morceaux.playlist_id GROUP BY mood;
