CREATE DATABASE IF NOT EXISTS moodtape_db;
USE moodtape_db;
CREATE TABLE playlist (
  identifiant INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
  nom VARCHAR(250) NOT NULL ,
  pseudo_du_createur VARCHAR(100) NOT NULL ,
  mood ENUM('study','gym','chill','road_trip','party'),
  public BOOL DEFAULT TRUE,
  date_de_creation DATE DEFAULT (CURRENT_DATE)
);

