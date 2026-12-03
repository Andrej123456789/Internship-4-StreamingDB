CREATE TYPE TITLE_TYPE AS ENUM (
	'series',
	'movie'
);

CREATE TYPE AGE_LIMIT AS ENUM (
	'U6',
	'U12',
	'U15',
	'U18'
);

CREATE TYPE STATUS AS ENUM (
	'announced',
	'available',
	'downloaded'
);

CREATE TABLE title (
	id_title SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	_type TITLE_TYPE,
	release_year INTEGER,
	country VARCHAR(100),
	_age_limit AGE_LIMIT,
	trailer BOOLEAN
);

CREATE TABLE genre (
	id_genre SERIAL PRIMARY KEY,
	name VARCHAR(50) NOT NULL
);

CREATE TABLE titile_genre (
	id_title SERIAL,
	id_genre SERIAL,

	PRIMARY KEY (id_title, id_genre),

	FOREIGN KEY (id_title) REFERENCES title(id_title),
	FOREIGN KEY (id_genre) REFERENCES genre(id_genre)
);
