CREATE TABLE actors (
    id SERIAL PRIMARY KEY,
    fullName TEXT NOT NULL,
    birthYear INT,
    nationality_id INT,
    image TEXT
);
