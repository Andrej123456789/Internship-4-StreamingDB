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

CREATE TABLE title_genre (
	id_title INTEGER,
	id_genre INTEGER,

	PRIMARY KEY (id_title, id_genre),

	FOREIGN KEY (id_title) REFERENCES title(id_title),
	FOREIGN KEY (id_genre) REFERENCES genre(id_genre)
);

CREATE TABLE season (
	id_season SERIAL PRIMARY KEY,
	id_title INTEGER NOT NULL,
	number INTEGER NOT NULL,
	release_year INTEGER,

	FOREIGN KEY (id_title) REFERENCES title(id_title),
	UNIQUE(id_title, number)
);

CREATE TABLE episode (
	id_episode SERIAL PRIMARY KEY,
	id_season INTEGER NOT NULL,
	name VARCHAR(100),
	number INTEGER NOT NULL,
	duration INTEGER,

	FOREIGN KEY (id_season) REFERENCES season(id_season),
	UNIQUE(id_season, number)
)
