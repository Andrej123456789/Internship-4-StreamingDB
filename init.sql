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

CREATE TYPE TITLE_STATUS AS ENUM (
	'announced',
	'available',
	'downloaded'
);

CREATE TYPE ROLE_TYPE AS ENUM (
	'leading',
	'supporting',
	'guest'
);

CREATE TYPE SUBSCRIPTION_NAME AS ENUM (
	'basic',
	'standard',
	'premium'
);

CREATE TYPE SUBSCRIPTION_STATUS AS ENUM (
	'active',
	'canceled',
	'expired'
);

CREATE TYPE SCREEN_QUALITY AS ENUM (
	'SD',
	'HD',
	'UHD'
);

CREATE TYPE ORDER_ITEM_TYPE AS ENUM (
	'rent',
	'purchase'
);

CREATE TYPE EMPLOYEE_ROLE AS ENUM (
	'editor',
	'moderator',
	'support',
	'administrator'
);

CREATE TYPE PREMIUM_STATUS AS ENUM (
	'active',
	'expired'
);

CREATE TABLE title (
	id_title SERIAL PRIMARY KEY,
	title_name VARCHAR(500) NOT NULL,
	title_type TITLE_TYPE,
	release_year INTEGER,
	country VARCHAR(100),
	_age_limit AGE_LIMIT,
	status TITLE_STATUS,
	trailer BOOLEAN
);

CREATE TABLE genre (
	id_genre SERIAL PRIMARY KEY,
	genre_name VARCHAR(50) NOT NULL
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
	season_number INTEGER NOT NULL,
	release_year INTEGER,

	FOREIGN KEY (id_title) REFERENCES title(id_title),
	UNIQUE (id_title, season_number)
);

CREATE TABLE episode (
	id_episode SERIAL PRIMARY KEY,
	id_season INTEGER NOT NULL,
	episode_name VARCHAR(500),
	episode_number INTEGER NOT NULL,
	duration FLOAT,

	FOREIGN KEY (id_season) REFERENCES season(id_season),
	UNIQUE (id_season, episode_number)
);

CREATE TABLE person (
	id_person SERIAL PRIMARY KEY,
	person_name VARCHAR(100) NOT NULL,
	surname VARCHAR(100),
	country VARCHAR(100),
	birth DATE,
	active BOOLEAN
);

CREATE TABLE title_person (
	id_title INTEGER,
	id_person INTEGER,

	PRIMARY KEY (id_title, id_person),

	FOREIGN KEY (id_title) REFERENCES title(id_title),
	FOREIGN KEY (id_person) REFERENCES person(id_person)
);

CREATE TABLE title_role (
	id_role SERIAL PRIMARY KEY,
	id_title INTEGER NOT NULL,
	id_person INTEGER NOT NULL,
	title_role_name VARCHAR(100) NOT NULL,
	_role_type ROLE_TYPE NOT NULL,

	FOREIGN KEY (id_title) REFERENCES title(id_title),
	FOREIGN KEY (id_person) REFERENCES person(id_person),

	UNIQUE(id_title, id_person, title_role_name)
);

CREATE TABLE subscription_plan (
	id_subscription_plan SERIAL PRIMARY KEY,
	subscription_plan_name SUBSCRIPTION_NAME NOT NULL,
	price FLOAT,
	max_screens INTEGER,
	quality SCREEN_QUALITY,
	_description VARCHAR(5000)
);

CREATE TABLE streaming_user (
	id_user SERIAL PRIMARY KEY,
	streaming_user_name VARCHAR(100) NOT NULL,
	surname VARCHAR(100),
	birth DATE NOT NULL CHECK (birth <= CURRENT_DATE - INTERVAL '16 years'),
	city VARCHAR(200),
	email VARCHAR(200),
	country VARCHAR(100)
);

CREATE TABLE streaming_subscription (
	id_streaming_subscription SERIAL PRIMARY KEY,
	id_user INTEGER NOT NULL,
	id_subscription_plan INTEGER NOT NULL,
	_start_date DATE,
	end_date DATE,
	_status SUBSCRIPTION_STATUS,
	total_price FLOAT,

	FOREIGN KEY (id_user) REFERENCES streaming_user(id_user),
	FOREIGN KEY (id_subscription_plan) REFERENCES subscription_plan(id_subscription_plan)
);

/* ---------------------------------------------- */

CREATE EXTENSION IF NOT EXISTS btree_gist;

ALTER TABLE streaming_subscription
ADD CONSTRAINT no_overlapping_active_subscriptions
EXCLUDE USING GIST (
    id_user WITH =,
    daterange(_start_date, end_date, '[]') WITH &&
)
WHERE (_status = 'active');

/* ---------------------------------------------- */

CREATE TABLE order_item (
	id_order_item SERIAL PRIMARY KEY,
	id_title INTEGER NOT NULL,
	order_type ORDER_ITEM_TYPE,
	price FLOAT,
	amount INTEGER
);

CREATE TABLE streaming_order (
	id_streaming_order SERIAL PRIMARY KEY,
	id_user INTEGER NOT NULL,
	id_order_item INTEGER NOT NULL,
	buy_time TIMESTAMP,
	price FLOAT,

	FOREIGN KEY (id_user) REFERENCES streaming_user(id_user),
	FOREIGN KEY (id_order_item) REFERENCES order_item(id_order_item)
);

CREATE TABLE review (
	id_review SERIAL PRIMARY KEY,
	id_user INTEGER NOT NULL,
	id_title INTEGER NOT NULL,
	stars INTEGER NOT NULL,
	_description VARCHAR(5000),
	date_creation DATE,

	FOREIGN KEY (id_user) REFERENCES streaming_user(id_user),
	FOREIGN KEY (id_title) REFERENCES title(id_title),

	UNIQUE (id_user, id_title),
	CHECK (stars BETWEEN 1 AND 10)
);

CREATE TABLE employee (
	id_employee SERIAL PRIMARY KEY,
	employee_name VARCHAR(100) NOT NULL,
	surname VARCHAR(100),
	birth DATE,
	_employee_role EMPLOYEE_ROLE,
	contact VARCHAR(200),
	NDA BOOLEAN,

	CONSTRAINT moderator_min_18 CHECK (
        _employee_role <> 'moderator'
        OR birth <= CURRENT_DATE - INTERVAL '18 years'
    )
);

CREATE TABLE premium (
	id_premium SERIAL PRIMARY KEY,
	id_user INTEGER NOT NULL,
	activation_date DATE,
	_status PREMIUM_STATUS,

	FOREIGN KEY (id_user) REFERENCES streaming_user(id_user)
);
