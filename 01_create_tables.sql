USE MediaLibrary;
GO

-- Drop in reverse order of creation: a table can't be dropped while another
-- table still points at it. New tables' drops go above these lines.

DROP TABLE IF EXISTS release_version;
DROP TABLE IF EXISTS version_ratio;

DROP TABLE IF EXISTS film_crew;
DROP TABLE IF EXISTS film_cast;
DROP TABLE IF EXISTS film_genre;
DROP TABLE IF EXISTS release;
DROP TABLE IF EXISTS version;

DROP TABLE IF EXISTS box_set;
DROP TABLE IF EXISTS person;
DROP TABLE IF EXISTS genre;
DROP TABLE IF EXISTS aspect_ratio;
DROP TABLE IF EXISTS format;
DROP TABLE IF EXISTS film;

CREATE TABLE film (
film_id INT IDENTITY(1,1) NOT NULL,
title NVARCHAR(200) NOT NULL,
release_year SMALLINT NULL,
overview NVARCHAR(MAX) NULL,
CONSTRAINT pk_film PRIMARY KEY (film_id)
);

CREATE TABLE format(
format_id INT IDENTITY(1,1) NOT NULL,
format_name NVARCHAR(30) NOT NULL,
CONSTRAINT pk_format PRIMARY KEY (format_id),
CONSTRAINT uq_format_name UNIQUE (format_name)
);

CREATE TABLE aspect_ratio(
aspect_ratio_id INT IDENTITY(1,1) NOT NULL,
aspect_ratio_value DECIMAL(3,2) NOT NULL,
CONSTRAINT pk_aspect_ratio PRIMARY KEY (aspect_ratio_id),
CONSTRAINT uq_aspect_ratio_value UNIQUE (aspect_ratio_value)
);

CREATE TABLE genre(
genre_id INT IDENTITY(1,1) NOT NULL,
genre_name NVARCHAR(50) NOT NULL,
CONSTRAINT pk_genre PRIMARY KEY (genre_id),
CONSTRAINT uq_genre_name UNIQUE (genre_name)
);

CREATE TABLE person(
person_id INT IDENTITY(1,1) NOT NULL,
full_name NVARCHAR(150) NOT NULL,
CONSTRAINT pk_person PRIMARY KEY (person_id)
);

CREATE TABLE box_set(
box_set_id INT IDENTITY(1,1) NOT NULL,
box_set_name NVARCHAR(200) NOT NULL,
CONSTRAINT pk_box_set PRIMARY KEY (box_set_id)
); 

CREATE TABLE version(
version_id INT IDENTITY(1,1) NOT NULL,
film_id INT NOT NULL,
version_name NVARCHAR(100) NOT NULL,
runtime_minutes SMALLINT NOT NULL,
version_year SMALLINT NULL,
CONSTRAINT pk_version PRIMARY KEY (version_id),
CONSTRAINT fk_version_film FOREIGN KEY (film_id) REFERENCES film (film_id)
);

CREATE TABLE release(
release_id INT IDENTITY(1,1) NOT NULL,
film_id INT NOT NULL,
box_set_id INT NULL,
packaging NVARCHAR(50) NULL,
region NVARCHAR(20) NULL,
publisher NVARCHAR(50) NULL,
location NVARCHAR(100) NULL,
CONSTRAINT pk_release PRIMARY KEY (release_id),
CONSTRAINT fk_release_film FOREIGN KEY (film_id) REFERENCES film (film_id),
CONSTRAINT fk_release_box_set FOREIGN KEY (box_set_id) REFERENCES box_set (box_set_id)
);

CREATE TABLE film_genre(
film_id INT NOT NULL,
genre_id INT NOT NULL,
CONSTRAINT pk_film_genre PRIMARY KEY (film_id, genre_id),
CONSTRAINT fk_film_genre_film FOREIGN KEY (film_id) REFERENCES film (film_id),
CONSTRAINT fk_film_genre_genre FOREIGN KEY (genre_id) REFERENCES genre (genre_id)
);

CREATE TABLE film_cast(
film_cast_id INT IDENTITY(1,1) NOT NULL,
film_id INT NOT NULL,
person_id INT NOT NULL,
character_name NVARCHAR(100) NULL,
billing_order SMALLINT NULL,
CONSTRAINT pk_film_cast PRIMARY KEY (film_cast_id),
CONSTRAINT fk_film_cast_film FOREIGN KEY (film_id) REFERENCES film (film_id),
CONSTRAINT fk_film_cast_person FOREIGN KEY (person_id) REFERENCES person (person_id)
);

CREATE TABLE film_crew(
film_crew_id INT IDENTITY(1,1) NOT NULL,
film_id INT NOT NULL,
person_id INT NOT NULL,
job NVARCHAR(100) NULL,
CONSTRAINT pk_film_crew PRIMARY KEY (film_crew_id),
CONSTRAINT fk_film_crew_film FOREIGN KEY (film_id) REFERENCES film (film_id),
CONSTRAINT fk_film_crew_person FOREIGN KEY (person_id) REFERENCES person (person_id)
);

CREATE TABLE version_ratio(
version_id INT NOT NULL,
aspect_ratio_id INT NOT NULL,
CONSTRAINT pk_version_ratio PRIMARY KEY (version_id, aspect_ratio_id),
CONSTRAINT fk_version_ratio_version FOREIGN KEY (version_id) REFERENCES version (version_id),
CONSTRAINT fk_version_ratio_aspect_ratio FOREIGN KEY (aspect_ratio_id) REFERENCES aspect_ratio (aspect_ratio_id)
);

CREATE TABLE release_version(
release_id INT NOT NULL,
version_id INT NOT NULL,
format_id INT NOT NULL,
is_3d BIT NOT NULL,

CONSTRAINT pk_release_version PRIMARY KEY (version_id, release_id, format_id, is_3d),
CONSTRAINT fk_release_version_version FOREIGN KEY (version_id) REFERENCES version (version_id),
CONSTRAINT fk_release_version_release FOREIGN KEY (release_id) REFERENCES release (release_id),
CONSTRAINT fk_release_version_format FOREIGN KEY (format_id) REFERENCES format (format_id),
);