USE MediaLibrary;
CREATE TABLE film (
film_id INT IDENTITY(1,1) NOT NULL,
title NVARCHAR(200) NOT NULL,
release_year SMALLINT NULL,
overview NVARCHAR(MAX) NULL,
CONSTRAINT pk_film PRIMARY KEY (film_id)
);