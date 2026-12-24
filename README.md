# Moodtape — Base de données

## Présentation du projet

**Moodtape** est un projet de conception et de gestion de base de données relationnelle réalisé dans le cadre d'un brief Back-End.

Le concept de Moodtape repose sur une approche musicale différente : au lieu de rechercher directement un morceau, l'utilisateur choisit une ambiance (*mood*) parmi cinq catégories :

- **Study** — Pour étudier et se concentrer.
- **Gym** — Pour s'entraîner.
- **Chill** — Pour se détendre.
- **Road Trip** — Pour accompagner les voyages.
- **Party** — Pour faire la fête.

L'objectif est de concevoir une base de données MySQL permettant de stocker, organiser et explorer des playlists ainsi que les morceaux qui les composent.

Ce projet couvre la modélisation relationnelle, la création des tables, l'insertion de données, les opérations CRUD et l'écriture de requêtes SQL, notamment avec des jointures et des fonctions d'agrégation.

## Objectifs

- Concevoir un modèle relationnel adapté aux besoins de Moodtape.
- Créer une base de données avec MySQL 8.
- Définir les contraintes d'intégrité et les relations entre les tables.
- Alimenter la base avec des données fictives.
- Manipuler les données avec les opérations CRUD.
- Explorer et analyser le catalogue à travers des requêtes SQL.
- Utiliser les jointures pour exploiter les relations entre les tables.

## Technologies utilisées

| Technologie | Utilisation |
|---|---|
| MySQL 8 | Système de gestion de base de données |
| Docker | Exécution de MySQL dans un conteneur |
| SQL | Création, manipulation et interrogation des données |
| Git & GitHub | Versionnement et gestion du projet |
| Terminal Linux | Exécution de toutes les commandes |

**Important :** Toutes les opérations sont réalisées depuis le terminal. Aucune interface graphique de gestion de base de données (phpMyAdmin, Adminer, MySQL Workbench, etc.) n'est utilisée.

## Structure du projet

```text
moodtape-database/
│
├── captures/
│   ├── docker-container.png
│   ├── database-connection.png
│   └── tables-description.png
│
├── docs/
│   ├── erd.png
│   └── erd-alternative.png
│
├── schema.sql
├── seed.sql
├── crud.sql
├── queries.sql
├── bonus_jointures.sql
│
└── README.md
```

## Modélisation de la base de données

### 1. Modèle relationnel principal (ERD)

La première version repose sur deux tables : `playlists` et `morceaux`.

Une playlist peut contenir plusieurs morceaux, tandis qu'un morceau appartient obligatoirement à une seule playlist.

**Cardinalité : 1:N (One-to-Many)**

![Diagramme ERD principal](docs/moodtape-db.png)

### Table `playlists`

Stocke les informations relatives aux playlists créées sur la plateforme.

| Attribut | Description |
|---|---|
| id | Identifiant unique, auto-incrémenté |
| nom | Nom de la playlist |
| pseudo_createur | Pseudo du créateur |
| mood | Ambiance de la playlist |
| est_publique | Visibilité publique ou privée |
| date_creation | Date de création |

### Table `morceaux`

Stocke les informations relatives aux morceaux musicaux.

| Attribut | Description |
|---|---|
| id | Identifiant unique, auto-incrémenté |
| titre | Titre du morceau |
| artiste | Nom de l'artiste |
| genre | Genre musical |
| duree_secondes | Durée du morceau en secondes |
| annee_sortie | Année de sortie |
| nombre_ecoutes | Nombre d'écoutes |
| date_ajout | Date d'ajout |
| playlist_id | Clé étrangère vers `playlists.id` |

### 2. Relations et contraintes

- Chaque table possède une clé primaire (`PRIMARY KEY`).
- `morceaux.playlist_id` est une clé étrangère (`FOREIGN KEY`).
- Les champs obligatoires utilisent `NOT NULL`.
- Les valeurs par défaut sont définies avec `DEFAULT`.
- Les valeurs autorisées pour les moods sont limitées à cinq catégories.
- La durée d'un morceau doit être strictement supérieure à zéro.
- Le nombre d'écoutes ne peut jamais être négatif.
- La visibilité d'une playlist est publique par défaut.
- La date de création et la date d'ajout correspondent à la date du jour par défaut.
- La suppression d'une playlist entraîne automatiquement la suppression de ses morceaux grâce à `ON DELETE CASCADE`.

### 3. Modèle relationnel alternatif (Bonus)

Dans une évolution possible de Moodtape, un même morceau pourrait appartenir à plusieurs playlists.

Pour prendre en charge cette fonctionnalité, la relation 1:N serait remplacée par une relation **N:N (Many-to-Many)**.

Une troisième table, `playlist_morceaux`, serait alors nécessaire pour gérer cette association.

Elle contiendrait notamment :

- `playlist_id` : clé étrangère vers `playlists`.
- `morceau_id` : clé étrangère vers `morceaux`.

Les deux clés étrangères formeraient une clé primaire composite afin d'éviter les associations en double.

![Diagramme ERD alternatif](docs/moodtape-manytomany.png)

Cette approche permettrait de réutiliser un même morceau dans plusieurs playlists sans dupliquer ses informations musicales.

## Scripts SQL

### `schema.sql` — Création de la structure

Ce fichier contient les instructions nécessaires pour :

- Créer la base de données `moodtape`.
- Sélectionner la base de données.
- Créer les tables `playlists` et `morceaux`.
- Définir les types de données, clés et contraintes.
- Mettre en place la relation entre les deux tables.

### `seed.sql` — Insertion des données

Ce fichier permet d'alimenter la base avec un jeu de données fictif respectant les exigences du brief :

- Au moins 5 playlists.
- Au moins une playlist privée.
- Au moins une playlist vide.
- Au moins 3 moods différents.
- Au moins 20 morceaux.
- Au moins 8 artistes différents.
- Au moins 5 genres musicaux.
- Des dates d'ajout réparties sur plusieurs mois.

Les titres et les artistes utilisés sont fictifs.

### `crud.sql` — Manipulation des données

Ce fichier regroupe les opérations CRUD :

- **INSERT** : ajouter un morceau à une playlist.
- **UPDATE** : augmenter le nombre d'écoutes d'un morceau.
- **DELETE** : retirer un morceau d'une playlist.

Les opérations UPDATE et DELETE sont précédées d'une requête SELECT permettant de vérifier les données concernées.

### `queries.sql` — Exploration et analyse

Ce fichier regroupe les requêtes SQL organisées en cinq niveaux de difficulté.

| Niveau | Notions abordées |
|---|---|
| Niveau 1 — Lire | SELECT, affichage des colonnes, DISTINCT |
| Niveau 2 — Filtrer | WHERE, LIKE, IN, BETWEEN |
| Niveau 3 — Trier et limiter | ORDER BY, ASC, DESC, LIMIT |
| Niveau 4 — Calculer | COUNT, AVG, MIN, MAX, SUM |
| Niveau 5 — Regrouper | GROUP BY, HAVING, agrégations |

Chaque requête est précédée d'un commentaire expliquant son objectif.

### `bonus_jointures.sql` — Jointures et relations

Ce fichier contient des requêtes supplémentaires permettant d'exploiter les relations entre les tables.

Les notions abordées comprennent :

- INNER JOIN : afficher les morceaux avec les informations de leur playlist.
- LEFT JOIN : identifier les playlists sans morceaux.
- GROUP BY : calculer le nombre de morceaux par mood.
- SUM : calculer la durée totale de chaque playlist.
- Agrégations combinées aux jointures.

## Installation et exécution

### Prérequis

- Docker installé et fonctionnel.
- Git installé.
- Un terminal Linux.
- Le client MySQL disponible dans le conteneur Docker.

### 1. Cloner le dépôt

```bash
git clone https://github.com/AGADI-amr/moodtape-database.git

cd moodtape-database
```

### 2. Démarrer le conteneur Docker

Le conteneur MySQL utilisé dans ce projet porte le nom `moodtape-db`.

Si le conteneur n'existe pas encore, le créer avec la commande Docker fournie dans le brief.

Vérifier ensuite son fonctionnement :

```bash
docker ps
```

### 3. Se connecter à MySQL

Ouvrir le client MySQL directement dans le conteneur :

```bash
docker exec -it moodtape-db mysql -u root -p
```

Saisir le mot de passe configuré lors de la création du conteneur.

### 4. Créer et vérifier la base de données

Depuis le client MySQL :

```sql
CREATE DATABASE moodtape;

SHOW DATABASES;

USE moodtape;
```

### 5. Exécuter les scripts SQL

Les fichiers SQL peuvent être exécutés directement depuis le terminal.

Pour cela, on utilise `docker exec` et la redirection d'entrée standard :

```bash
docker exec -i moodtape-db sh -c \
'exec mysql -uroot -p"$MYSQL_ROOT_PASSWORD" moodtape' \
< schema.sql
```

Exécuter ensuite les autres scripts dans l'ordre :

```bash
docker exec -i moodtape-db sh -c \
'exec mysql -uroot -p"$MYSQL_ROOT_PASSWORD" moodtape' \
< seed.sql

docker exec -i moodtape-db sh -c \
'exec mysql -uroot -p"$MYSQL_ROOT_PASSWORD" moodtape' \
< crud.sql

docker exec -i moodtape-db sh -c \
'exec mysql -uroot -p"$MYSQL_ROOT_PASSWORD" moodtape' \
< queries.sql

docker exec -i moodtape-db sh -c \
'exec mysql -uroot -p"$MYSQL_ROOT_PASSWORD" moodtape' \
< bonus_jointures.sql
```

**Remarque :** cette méthode suppose que la variable `MYSQL_ROOT_PASSWORD` est définie dans le conteneur. Adapter la commande si la configuration Docker utilise une autre méthode d'authentification.

### 6. Vérifier la structure

Se connecter à MySQL :

```bash
docker exec -it moodtape-db mysql -u root -p moodtape
```

Afficher les tables :

```sql
SHOW TABLES;
```

Vérifier la structure de chaque table :

```sql
DESCRIBE playlists;

DESCRIBE morceaux;
```

## Réinitialisation de la base de données

Pour effectuer un test complet depuis une base vide, supprimer puis recréer la base :

```sql
DROP DATABASE moodtape;

CREATE DATABASE moodtape;

USE moodtape;
```

Relancer ensuite les scripts dans l'ordre indiqué précédemment.

Cette procédure permet de vérifier que la structure, les données et les requêtes fonctionnent correctement sans dépendre d'une exécution précédente.

## Captures d'écran

Le dossier `captures/` regroupe les preuves de réalisation du projet :

- État du conteneur Docker.
- Connexion au serveur MySQL depuis le terminal.
- Création et vérification de la base de données.
- Structure des tables avec DESCRIBE.
- Exécution des scripts SQL et résultats de certaines requêtes.

## Bonnes pratiques appliquées

- Mots-clés SQL écrits en majuscules.
- Tables et colonnes nommées en `snake_case`.
- Indentation et organisation du code SQL.
- Commentaires explicatifs avant chaque requête.
- Utilisation de clés primaires et étrangères.
- Respect des contraintes d'intégrité.
- Vérification des données avant les opérations UPDATE et DELETE.
- Exécution des scripts depuis le terminal.
- Versionnement du projet avec Git.

## Auteur

**Aamr El Gadiri**

Projet réalisé individuellement dans le cadre de la formation en développement Web Full Stack à YouCode UM6P.

---

*Projet pédagogique — Moodtape Database | Décembre 2026*
