
CREATE TABLE IF NOT EXISTS nationalities (
    id SERIAL PRIMARY KEY,
    title VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS genres (
    id SERIAL PRIMARY KEY,
    title VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS studios (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    founded VARCHAR(50),
    logo TEXT,
    notableFilms TEXT,
    awards TEXT,
    typesOfProduction TEXT,
    collaborations TEXT
);

CREATE TABLE IF NOT EXISTS actors (
    id SERIAL PRIMARY KEY,
    fullName VARCHAR(255) NOT NULL,
    birthYear VARCHAR(10),
    nationality VARCHAR(50),
    image TEXT
);

CREATE TABLE IF NOT EXISTS directors (
    id SERIAL PRIMARY KEY,
    fullName VARCHAR(255) NOT NULL,
    birthYear VARCHAR(10),
    nationality VARCHAR(50),
    image TEXT
);

CREATE TABLE IF NOT EXISTS movies (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    poster TEXT
);


CREATE TABLE IF NOT EXISTS movie_actors (
    movie_id INT REFERENCES movies(id),
    actor_id INT REFERENCES actors(id),
    PRIMARY KEY (movie_id, actor_id)
);

CREATE TABLE IF NOT EXISTS movie_directors (
    movie_id INT REFERENCES movies(id),
    director_id INT REFERENCES directors(id),
    PRIMARY KEY (movie_id, director_id)
);

CREATE TABLE IF NOT EXISTS movie_genres (
    movie_id INT REFERENCES movies(id),
    genre_id INT REFERENCES genres(id),
    PRIMARY KEY (movie_id, genre_id)
);

CREATE TABLE IF NOT EXISTS movie_studios (
    movie_id INT REFERENCES movies(id),
    studio_id INT REFERENCES studios(id),
    PRIMARY KEY (movie_id, studio_id)
);

INSERT INTO nationalities (id, title) VALUES
(1,'USA'), (2,'UK'), (3,'Canada'), (4,'New Zealand'), (5,'Australia'),
(6,'France'), (7,'Germany'), (8,'Italy'), (9,'Spain'), (10,'India');


INSERT INTO genres (id, title) VALUES
(1,'Action'),(2,'Adventure'),(3,'Comedy'),(4,'Drama'),(5,'Romance'),
(6,'Sci-Fi'),(7,'Fantasy'),(8,'Thriller'),(9,'Crime'),(10,'Horror'),
(11,'Superhero'),(12,'Family');


INSERT INTO studios (id, title, location, founded, logo, notableFilms, awards, typesOfProduction, collaborations) VALUES
(1,'Lucasfilm Ltd. LLC','San Francisco','1971','https://upload.wikimedia.org/wikipedia/commons/thumb/2/25/Lucasfilm_logo.svg/250px-Lucasfilm_logo.svg.png','Star Wars, Indiana Jones','Academy Awards, BAFTA Awards','Film, Television','Disney, Industrial Light & Magic'),
(2,'20th Century Studios, Inc.','Los Angeles','1935','https://upload.wikimedia.org/wikipedia/ru/thumb/5/5e/20th_Century_Studios.svg/250px-20th_Century_Studios.svg.png','Avatar, Titanic','Academy Awards, Golden Globe Awards','Film, Television','Fox, Disney'),
(3,'Walt Disney Pictures','Burbank','1923','https://www.conservapedia.com/images/thumb/2/2f/656px-The_WaltDisney_Company-Logo.png/250px-656px-The_WaltDisney_Company-Logo.png','The Lion King, Frozen','Academy Awards, Annie Awards','Film, Television, Animation','Pixar, Marvel'),
(4,'Warner Bros.','Burbank','1923','https://cdn.ruwiki.ru/commonswiki/files/thumb/5/53/Warner_Bros_Interactive_Entertainment_2019.png/250px-Warner_Bros_Interactive_Entertainment_2019.png','Harry Potter, The Dark Knight','Academy Awards, Golden Globe Awards','Film, Television, Animation','DC Comics, HBO'),
(5,'Universal Pictures','Universal City','1912','https://upload.wikimedia.org/wikipedia/uk/thumb/8/83/Universal_Studios_%D0%BB%D0%BE%D0%B3%D0%BE.jpg/250px-Universal_Studios_%D0%BB%D0%BE%D0%B3%D0%BE.jpg','Jurassic Park, E.T.','Academy Awards, BAFTA Awards','Film, Television','Focus Features, Illumination Entertainment'),
(6,'Paramount Pictures','Los Angeles','1912','https://pbs.twimg.com/profile_images/1686797997362065408/zP_xHXQI_400x400.jpg','Transformers, Mission: Impossible','Academy Awards, Golden Globe Awards','Film, Television','Nickelodeon, DreamWorks'),
(7,'New Line Cinema','Burbank','1967','https://images-wixmp-ed30a86b8c4ca887773594c2.wixmp.com/f/01093dcf-3500-4866-b84d-fb3c90fa9cfc/dhgp7t8-c784460f-d089-420d-bf10-e2be4fa67aa6.png/v1/fill/w_484,h_267/new_line_cinema_2024_logo_texture_one_by_mfdanhstudiosart_dhgp7t8-fullview.png','The Conjuring, A Nightmare on Elm Street','Academy Awards, Teen Choice Awards','Film','Warner Bros.'),
(8,'Columbia Pictures','Culver City','1924','https://i.ytimg.com/vi/-p4q2WRfwDc/oar2.jpg?sqp=-oaymwEYCJUDENAFSFqQAgHyq4qpAwcIARUAAIhC&rs=AOn4CLA-hpgOTxZp0INyAZUzM4CW56mKNQ','Men in Black, Spider-Man','Academy Awards, BAFTA Awards','Film, Television','Sony Pictures'),
(9,'MGM Studios','Beverly Hills','1924','https://www.mgmaudio.ch/web/image/website/1/favicon?unique=ca1fd6d','The Wizard of Oz, James Bond series','Academy Awards, Golden Globe Awards','Film, Television','United Artists'),
(10,'TriStar Pictures','Los Angeles','1982','https://upload.wikimedia.org/wikipedia/uk/b/b4/TriStar_Pictures.jpg','The Silence of the Lambs, Jerry Maguire','Academy Awards, BAFTA Awards','Film, Television','Sony Pictures');


INSERT INTO actors (id, fullName, birthYear, nationality, image) VALUES
(1,'Harrison Ford','1942','USA','https://upload.wikimedia.org/wikipedia/commons/thumb/3/34/Harrison_Ford_by_Gage_Skidmore_3.jpg/274px-Harrison_Ford_by_Gage_Skidmore_3.jpg'),
(2,'Johnny Depp','1963','USA','https://upload.wikimedia.org/wikipedia/commons/thumb/7/79/Johnny_Depp_Deauville_2019.jpg/220px-Johnny_Depp_Deauville_2019.jpg'),
(3,'Sigourney Weaver','1949','USA','https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Sigourney_Weaver_by_Gage_Skidmore_4.jpg/250px-Sigourney_Weaver_by_Gage_Skidmore_4.jpg'),
(4,'Keanu Reeves','1964','Canada','https://images.uncyclomedia.co/desencyclopedie/fr/thumb/9/93/KeanuR4.jpg/250px-KeanuR4.jpg'),
(5,'Kenneth Branagh','1960','UK','https://upload.wikimedia.org/wikipedia/commons/thumb/9/93/Kenneth_Branagh_at_diff_2015.jpg/250px-Kenneth_Branagh_at_diff_2015.jpg'),
(6,'Al Pacino','1940','USA','https://d26oc3sg82pgk3.cloudfront.net/files/media/edit/image/55825/square_thumb%402x.jpg'),
(7,'Leonardo DiCaprio','1974','USA','https://i.pinimg.com/474x/14/36/b0/1436b013ddbf4dacb9dae13b1dd5a832.jpg'),
(8,'Ian McKellen','1939','UK','https://cdn10.bigcommerce.com/s-x8dfmo/products/5074/images/28131/Ian-McKellen-in-X-Men-Premium-Photograph-and-Poster-1016864__68726.1432422837.1280.1280.jpg'),
(9,'Christian Bale','1974','UK','https://i.pinimg.com/474x/b5/e4/5c/b5e45c02ebc45ddebc09eef1dbc261a6.jpg'),
(10,'Tom Hanks','1956','USA','https://t1.pixers.pics/img-1fb6f67c/posters-tom-hanks.jpg?H4sIAAAAAAAAA3WOS27EIBBEr4Ml7G5svr7B7OYGFgY8ceIPAiYZ5fTBirKMetFVLVXXg-eR7RLAhaOEBPvq_RZgWbfq8phCXr8DQSqEbMZ63QgiNuP5GZJLZyQtGyRtRU9Fz6lE3YxftiZ3mz7IWykxjwB56OL6qu_qchncnqFHpgA1CKONEY5zj85Psc3FHt4m33J8Sezi8aB4TfNHohCpughKWndSkc7aVch7fDTwT9-vhpqC-w0YA33p6X5jTE-9nRlz0nMvrJCzwGB9QMmNkkMQkk1iVnZWM5pFezl1PylnbEUvAQAA');

CREATE TABLE IF NOT EXISTS nationalities (
    id SERIAL PRIMARY KEY,
    title VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS genres (
    id SERIAL PRIMARY KEY,
    title VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS studios (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    founded VARCHAR(50),
    logo TEXT,
    notableFilms TEXT,
    awards TEXT,
    typesOfProduction TEXT,
    collaborations TEXT
);

CREATE TABLE IF NOT EXISTS actors (
    id SERIAL PRIMARY KEY,
    fullName VARCHAR(255) NOT NULL,
    birthYear VARCHAR(10),
    nationality VARCHAR(50),
    image TEXT
);

CREATE TABLE IF NOT EXISTS directors (
    id SERIAL PRIMARY KEY,
    fullName VARCHAR(255) NOT NULL,
    birthYear VARCHAR(10),
    nationality VARCHAR(50),
    image TEXT
);

CREATE TABLE IF NOT EXISTS movies (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    poster TEXT
);


CREATE TABLE IF NOT EXISTS movie_actors (
    movie_id INT REFERENCES movies(id),
    actor_id INT REFERENCES actors(id),
    PRIMARY KEY (movie_id, actor_id)
);

CREATE TABLE IF NOT EXISTS movie_directors (
    movie_id INT REFERENCES movies(id),
    director_id INT REFERENCES directors(id),
    PRIMARY KEY (movie_id, director_id)
);

CREATE TABLE IF NOT EXISTS movie_genres (
    movie_id INT REFERENCES movies(id),
    genre_id INT REFERENCES genres(id),
    PRIMARY KEY (movie_id, genre_id)
);

CREATE TABLE IF NOT EXISTS movie_studios (
    movie_id INT REFERENCES movies(id),
    studio_id INT REFERENCES studios(id),
    PRIMARY KEY (movie_id, studio_id)
);

INSERT INTO nationalities (id, title) VALUES
(1,'USA'), (2,'UK'), (3,'Canada'), (4,'New Zealand'), (5,'Australia'),
(6,'France'), (7,'Germany'), (8,'Italy'), (9,'Spain'), (10,'India');

-- Genres
INSERT INTO genres (id, title) VALUES
(1,'Action'),(2,'Adventure'),(3,'Comedy'),(4,'Drama'),(5,'Romance'),
(6,'Sci-Fi'),(7,'Fantasy'),(8,'Thriller'),(9,'Crime'),(10,'Horror'),
(11,'Superhero'),(12,'Family');


INSERT INTO studios (id, title, location, founded, logo, notableFilms, awards, typesOfProduction, collaborations) VALUES
(1,'Lucasfilm Ltd. LLC','San Francisco','1971','https://upload.wikimedia.org/wikipedia/commons/thumb/2/25/Lucasfilm_logo.svg/250px-Lucasfilm_logo.svg.png','Star Wars, Indiana Jones','Academy Awards, BAFTA Awards','Film, Television','Disney, Industrial Light & Magic'),
(2,'20th Century Studios, Inc.','Los Angeles','1935','https://upload.wikimedia.org/wikipedia/ru/thumb/5/5e/20th_Century_Studios.svg/250px-20th_Century_Studios.svg.png','Avatar, Titanic','Academy Awards, Golden Globe Awards','Film, Television','Fox, Disney'),
(3,'Walt Disney Pictures','Burbank','1923','https://www.conservapedia.com/images/thumb/2/2f/656px-The_WaltDisney_Company-Logo.png/250px-656px-The_WaltDisney_Company-Logo.png','The Lion King, Frozen','Academy Awards, Annie Awards','Film, Television, Animation','Pixar, Marvel'),
(4,'Warner Bros.','Burbank','1923','https://cdn.ruwiki.ru/commonswiki/files/thumb/5/53/Warner_Bros_Interactive_Entertainment_2019.png/250px-Warner_Bros_Interactive_Entertainment_2019.png','Harry Potter, The Dark Knight','Academy Awards, Golden Globe Awards','Film, Television, Animation','DC Comics, HBO'),
(5,'Universal Pictures','Universal City','1912','https://upload.wikimedia.org/wikipedia/uk/thumb/8/83/Universal_Studios_%D0%BB%D0%BE%D0%B3%D0%BE.jpg/250px-Universal_Studios_%D0%BB%D0%BE%D0%B3%D0%BE.jpg','Jurassic Park, E.T.','Academy Awards, BAFTA Awards','Film, Television','Focus Features, Illumination Entertainment'),
(6,'Paramount Pictures','Los Angeles','1912','https://pbs.twimg.com/profile_images/1686797997362065408/zP_xHXQI_400x400.jpg','Transformers, Mission: Impossible','Academy Awards, Golden Globe Awards','Film, Television','Nickelodeon, DreamWorks'),
(7,'New Line Cinema','Burbank','1967','https://images-wixmp-ed30a86b8c4ca887773594c2.wixmp.com/f/01093dcf-3500-4866-b84d-fb3c90fa9cfc/dhgp7t8-c784460f-d089-420d-bf10-e2be4fa67aa6.png/v1/fill/w_484,h_267/new_line_cinema_2024_logo_texture_one_by_mfdanhstudiosart_dhgp7t8-fullview.png','The Conjuring, A Nightmare on Elm Street','Academy Awards, Teen Choice Awards','Film','Warner Bros.'),
(8,'Columbia Pictures','Culver City','1924','https://i.ytimg.com/vi/-p4q2WRfwDc/oar2.jpg?sqp=-oaymwEYCJUDENAFSFqQAgHyq4qpAwcIARUAAIhC&rs=AOn4CLA-hpgOTxZp0INyAZUzM4CW56mKNQ','Men in Black, Spider-Man','Academy Awards, BAFTA Awards','Film, Television','Sony Pictures'),
(9,'MGM Studios','Beverly Hills','1924','https://www.mgmaudio.ch/web/image/website/1/favicon?unique=ca1fd6d','The Wizard of Oz, James Bond series','Academy Awards, Golden Globe Awards','Film, Television','United Artists'),
(10,'TriStar Pictures','Los Angeles','1982','https://upload.wikimedia.org/wikipedia/uk/b/b4/TriStar_Pictures.jpg','The Silence of the Lambs, Jerry Maguire','Academy Awards, BAFTA Awards','Film, Television','Sony Pictures');


INSERT INTO actors (id, fullName, birthYear, nationality, image) VALUES
(1,'Harrison Ford','1942','USA','https://upload.wikimedia.org/wikipedia/commons/thumb/3/34/Harrison_Ford_by_Gage_Skidmore_3.jpg/274px-Harrison_Ford_by_Gage_Skidmore_3.jpg'),
(2,'Johnny Depp','1963','USA','https://upload.wikimedia.org/wikipedia/commons/thumb/7/79/Johnny_Depp_Deauville_2019.jpg/220px-Johnny_Depp_Deauville_2019.jpg'),
(3,'Sigourney Weaver','1949','USA','https://upload.wikimedia.org/wikipedia/commons/thumb/8/8d/Sigourney_Weaver_by_Gage_Skidmore_4.jpg/250px-Sigourney_Weaver_by_Gage_Skidmore_4.jpg'),
(4,'Keanu Reeves','1964','Canada','https://images.uncyclomedia.co/desencyclopedie/fr/thumb/9/93/KeanuR4.jpg/250px-KeanuR4.jpg'),
(5,'Kenneth Branagh','1960','UK','https://upload.wikimedia.org/wikipedia/commons/thumb/9/93/Kenneth_Branagh_at_diff_2015.jpg/250px-Kenneth_Branagh_at_diff_2015.jpg'),
(6,'Al Pacino','1940','USA','https://d26oc3sg82pgk3.cloudfront.net/files/media/edit/image/55825/square_thumb%402x.jpg'),
(7,'Leonardo DiCaprio','1974','USA','https://i.pinimg.com/474x/14/36/b0/1436b013ddbf4dacb9dae13b1dd5a832.jpg'),
(8,'Ian McKellen','1939','UK','https://cdn10.bigcommerce.com/s-x8dfmo/products/5074/images/28131/Ian-McKellen-in-X-Men-Premium-Photograph-and-Poster-1016864__68726.1432422837.1280.1280.jpg'),
(9,'Christian Bale','1974','UK','https://i.pinimg.com/474x/b5/e4/5c/b5e45c02ebc45ddebc09eef1dbc261a6.jpg'),
(10,'Tom Hanks','1956','USA','https://t1.pixers.pics/img-1fb6f67c/posters-tom-hanks.jpg?H4sIAAAAAAAAA3WOS27EIBBEr4Ml7G5svr7B7OYGFgY8ceIPAiYZ5fTBirKMetFVLVXXg-eR7RLAhaOEBPvq_RZgWbfq8phCXr8DQSqEbMZ63QgiNuP5GZJLZyQtGyRtRU9Fz6lE3YxftiZ3mz7IWykxjwB56OL6qu_qchncnqFHpgA1CKONEY5zj85Psc3FHt4m33J8Sezi8aB4TfNHohCpughKWndSkc7aVch7fDTwT9-vhpqC-w0YA33p6X5jTE-9nRlz0nMvrJCzwGB9QMmNkkMQkk1iVnZWM5pFezl1PylnbEUvAQAA');

INSERT INTO directors (id, fullName, birthYear, nationality, image) VALUES
(1,'Steven Spielberg','1946','USA','https://upload.wikimedia.org/wikipedia/commons/thumb/0/01/Ready_Player_One_Japan_Premiere_Red_Carpet_Steven_Spielberg_%2841604920761%29_%28cropped%29.jpg/240px-Ready_Player_One_Japan_Premiere_Red_Carpet_Steven_Spielberg_%2841604920761%29_%28cropped%29.jpg'),
(2,'Ridley Scott','1937','UK','https://upload.wikimedia.org/wikipedia/commons/thumb/d/db/Ridley_Scott_%2823716888011%29.jpg/250px-Ridley_Scott_%2823716888011%29.jpg'),
(3,'James Cameron','1954','Canada','https://upload.wikimedia.org/wikipedia/commons/thumb/f/fe/James_Cameron_by_Gage_Skidmore.jpg/240px-James_Cameron_by_Gage_Skidmore.jpg'),
(4,'Christopher Nolan','1970','UK','https://upload.wikimedia.org/wikipedia/commons/thumb/c/c4/Christopher_Nolan%2C_London%2C_2013_%28crop%29.jpg/250px-Christopher_Nolan%2C_London%2C_2013_%28crop%29.jpg'),
(5,'Wes Anderson','1969','USA','https://upload.wikimedia.org/wikipedia/commons/thumb/e/e7/Wes_Anderson-20140206-85.jpg/250px-Wes_Anderson-20140206-85.jpg'),
(6,'Peter Jackson','1961','New Zealand','https://images.prom.ua/5852232747_w600_h600_5852232747.jpg'),
(7,'Francis Ford Coppola','1939','USA','https://cdn.prod.www.spiegel.de/images/6918c280-d78f-431c-b7bf-8c4632497c06_w256_r1_fpx55.29_fpy46.97.jpg'),
(8,'James Cameron','1954','Canada','https://news.artnet.com/app/news-upload/2021/11/GettyImages-1152264124-256x256.jpg'),
(9,'Quentin Tarantino','1963','USA','https://posterdrops-images.s3.amazonaws.com/uploads/director/middle/171_20231004_200853.webp'),
(10,'George Lucas','1944','USA','https://image.enjoymovie.net/ddKRRDC_5c45N6ybFbAHAswJ1ps=/256x256/smart/core/p/-kwg8xldAR.jpg');

INSERT INTO movies (id, title, poster) VALUES
(1,'Indiana Jones','https://cdn.europosters.eu/image/1300/%D0%9F%D0%BB%D0%B0%D0%BA%D0%B0%D1%82%D0%B8/indiana-jones-kingdom-of-the-i13412.jpg'),
(2,'Batman','https://d26oc3sg82pgk3.cloudfront.net/files/media/edit/image/33791/square_thumb%402x.jpg'),
(3,'Home Alone','https://media.plus.rtl.de/music-deezer/cover/4149242a41a6ed4390bfa9819c72949d/256x256-000000-80-0-0.jpg'),
(4,'Aliens','https://upload.wikimedia.org/wikipedia/ru/f/fb/Aliens_poster.jpg'),
(5,'Pirates of the Caribbean','https://upload.wikimedia.org/wikipedia/ru/7/79/Pirates-of-the-Caribbean-The-Curse-of-the-Black-Pearl-.jpg'),
(6,'Inception','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRjzcjsVVLdvd_LoWY0eMt8XrQUhcFbPU687g&s'),
(7,'The Lord of the Rings: The Fellowship of the Ring','https://www.hiveworkshop.com/data/ratory-images/2/2512-311251009dad640bea82a457e850cd2d.jpg'),
(8,'The Godfather','https://upload.wikimedia.org/wikipedia/en/1/1c/Godfather_ver1.jpg'),
(9,'Jurassic Park','https://upload.wikimedia.org/wikipedia/en/e/e7/Jurassic_Park_poster.jpg'),
(10,'Forrest Gump','https://upload.wikimedia.org/wikipedia/en/6/67/Forrest_Gump_poster.jpg');


INSERT INTO movie_actors (movie_id, actor_id) VALUES
(1,1),(2,9),(3,10),(4,3),(5,2),(6,7),(7,8),(8,6),(9,1),(10,10);


INSERT INTO movie_directors (movie_id, director_id) VALUES
(1,1),(2,4),(3,4),(4,3),(5,2),(6,4),(7,6),(8,7),(9,1),(10,4);


INSERT INTO movie_genres (movie_id, genre_id) VALUES
(1,1),(1,2),(2,1),(2,11),(3,3),(3,12),(4,6),(4,1),(4,10),(5,1),(5,2),(5,7),(6,6),(6,8),(6,1),(7,7),(7,2),(8,9),(8,4),(9,2),(9,6),(9,8),(10,4),(10,5);


INSERT INTO movie_studios (movie_id, studio_id) VALUES
(1,1),(2,4),(3,2),(4,2),(5,3),(6,4),(7,7),(8,6),(9,5),(10,6);

