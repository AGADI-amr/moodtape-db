CREATE DATABASE IF NOT EXISTS moodtape_db;
USE moodtape_db;
CREATE TABLE playlist (
  identifiant INT PRIMARY KEY AUTO_INCREMENT,
  nom VARCHAR(250) NOT NULL ,
  pseudo_du_createur VARCHAR(100) NOT NULL ,
  mood ENUM('study','gym','chill','road_trip','party'),
  public BOOL DEFAULT TRUE,
  date_de_creation DATE DEFAULT (CURRENT_DATE)
);
RENAME TABLE playlist TO playlists;
CREATE TABLE morceaux (
  identifiant INT PRIMARY KEY AUTO_INCREMENT,
  titre VARCHAR(100) NOT NULL,
  artiste VARCHAR(100) NOT NULL,
  genre VARCHAR(45) NOT NULL,
  duree_en_secondes INT NOT NULL CHECK (duree_en_secondes > 0),
  annee_de_sortie YEAR,
  nb_ecoutes INT DEFAULT 0 CHECK (nb_ecoutes >=0),
  date_ajout DATE DEFAULT (CURRENT_DATE),
  playlist_id INT NOT NULL,
  CONSTRAINT fk_playlist  FOREIGN KEY (playlist_id) REFERENCES playlists(identifiant) ON DELETE CASCADE
);
