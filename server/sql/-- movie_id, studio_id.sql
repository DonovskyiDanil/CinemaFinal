-- movie_id, genre_id
INSERT INTO movie_genres(movie_id, genre_id) VALUES
(1, 2), (1, 1),       -- Indiana Jones → Adventure, Action
(2, 1), (2, 11),      -- Batman → Action, Superhero
(3, 3), (3, 12),      -- Home Alone → Comedy, Family
(4, 6), (4, 1), (4, 10), -- Aliens → Sci-Fi, Action, Horror
(5, 2), (5, 7), (5, 1),  -- Pirates of the Caribbean → Adventure, Fantasy, Action
(6, 6), (6, 8), (6, 1),  -- Inception → Sci-Fi, Thriller, Action
(7, 7), (7, 2),       -- Lord of the Rings → Fantasy, Adventure
(8, 9), (8, 4),       -- Godfather → Crime, Drama
(9, 2), (9, 6), (9, 8),  -- Jurassic Park → Adventure, Sci-Fi, Thriller
(10, 4), (10, 5);     -- Forrest Gump → Drama, Romance
