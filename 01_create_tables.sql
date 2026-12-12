USE MediaLibrary;
GO

-- Drop in reverse order of creation: a table can't be dropped while another
-- table still points at it. New tables' drops go above these lines.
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