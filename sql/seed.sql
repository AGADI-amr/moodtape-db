INSERT INTO playlists (nom,pseudo_du_createur,mood,public,date_de_creation)
VALUES ('listen later','agadi','chill',0,DEFAULT),
  ('on my way','chifor','road_trip',1,DEFAULT),
  ('favorites','ael-gadi','chill',1,DEFAULT),
  ('','',NULL,NULL,NULL),
  ("let's dance",'meandthem',NULL,1,DEFAULT);

INSERT INTO morceaux (titre,artiste,genre,duree_en_secondes,annee_de_sortie,nb_ecoutes,date_ajout,playlist_id)
VALUES ('ara zid', 'el esassi', 'chaabi', 360, 2014, 15420, DEFAULT, 9),
    ('i believe i can fly', 'david', 'POP', 240, 2023, 8930, DEFAULT, 6),
    ('oceanic', 'sophia chen', 'AMBIENT', 285, 2020, 4210, DEFAULT, 5),
    ('thunder & lightning', 'maya lin', 'ELECTRO', 230, 2021, 12300, DEFAULT, 6),
    ('dark knight', 'liam stone', 'ROCK', 250, 2016, 19850, DEFAULT, 6),
    ('triq salama', 'amine berrada', 'chaabi', 325, 2017, 24100, DEFAULT, 9),
    ('lmouja jaya', 'tariq mansouri', 'chaabi', 300, 2021, 11050, DEFAULT, 7),
    ('baba mimoun', 'maalem driss', 'gnawa', 420, 2019, 31200, DEFAULT, 7),
    ('lumiere', 'alice dupart', 'ORCHESTRA', 343, 2024, 3400, DEFAULT, 7),
    ('sunset', 'nora reed', 'chill', 210, 2021, 9650, DEFAULT, 5),
    ('neon heartbeat', 'sara lane', 'POP', 202, 2022, 14780, DEFAULT, 6),
    ('guembri trace', 'maalem youssef', 'gnawa', 480, 2017, 28900, DEFAULT, 9),
    ('asphalt dreams', 'devon brooks', 'driving', 260, 2020, 7820, DEFAULT, 6),
    ('Chaeir choaraa', 'lil redouane', 'rap', 188, 2023, 45600, DEFAULT, 5),
    ('ocean breeze', 'mila chen', 'chill', 225, 2024, 5120, DEFAULT, 7),
    ('electric summer', 'chloe hart', 'POP', 199, 2021, 16400, DEFAULT, 6),
    ('fast & furios', 'liam mercer', 'driving', 275, 2022, 11290, DEFAULT, 6),
    ('peek a boo', 'omar blaze', 'rap', 205, 2024, 38900, DEFAULT, 7),
    ('rainy window', 'elena moss', 'chill', 190, 2020, 8340, DEFAULT, 5),
    ('lost light', 'tessa bell', 'POP', 212, 2023, 10500, DEFAULT, 9);
