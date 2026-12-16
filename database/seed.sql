PRAGMA foreign_keys = ON;

INSERT INTO Studio (Name, Country) VALUES
('Clyde Phillips Productions', 'USA'),
('Showtime Studios', 'USA'),
('Counterpart Studios', 'USA'),
('Universal Pictures', 'USA'),
('Amblin Entertainment', 'USA'),
('Warner Bros. Pictures', 'USA'),
('Legendary Pictures', 'USA'),
('Marvel Studios', 'USA'),
('DC Studios', 'USA'),
('Pixar Animation Studios', 'USA'),
('Netflix Productions', 'USA'),
('HBO Productions', 'USA'),
('BBC Studios', 'UK'),
('Studio Ghibli', 'Japan');

INSERT INTO Genre (Genre) VALUES
('Crime'),
('Drama'),
('Thriller'),
('Sci-Fi'),
('Action'),
('Adventure'),
('Fantasy'),
('Comedy'),
('Horror'),
('Romance'),
('Animation'),
('Mystery'),
('Documentary'),
('Biography');

INSERT INTO Content (Content_ID, Title, Release_Date, Average_Rating, Description, Popularity) VALUES
(1, 'Dexter: Resurrection', '2025-07-11', 9.1, 'Dexter Morgan awakens from a coma and sets out for New York City, determined to find Harrison and make things right. But when Miami Metro''s Angel Batista arrives with questions, Dexter realizes his past is catching up to him fast.', 66);

INSERT INTO Series (Content_ID, Total_Episodes, Trailer, Season_Number) VALUES
(1, 10, 'https://youtu.be/84o1Q6fB20k', 1);

INSERT INTO Season (Season_ID, Series_ID, Season_Index, Episode_Number) VALUES
(1, 1, 1, 10);

INSERT INTO GenreContent (Genre_Name, Content_ID) VALUES
('Crime', 1),
('Drama', 1),
('Thriller', 1);

INSERT INTO Produced (Studio_Name, Content_ID) VALUES
('Clyde Phillips Productions', 1),
('Showtime Studios', 1),
('Counterpart Studios', 1);

INSERT INTO Person (Person_ID, Name, Age, Nationality) VALUES
(1, 'Michael C. Hall', 54, 'American'),
(2, 'Uma Thurman', 55, 'American'),
(3, 'Clyde Philips', 68, 'American'),
(21, 'Jennifer Carpenter', 45, 'American'),
(22, 'David Zayas', 63, 'American'),
(23, 'James Remar', 70, 'American');

INSERT INTO Actor (Person_ID) VALUES
(1), (2), (21), (22), (23);

INSERT INTO Director (Person_ID) VALUES
(3);

INSERT INTO Writer (Person_ID) VALUES
(3);

INSERT INTO Participated (Person_ID, Content_ID, Is_Actor, Is_Director, Is_Writer) VALUES
(1, 1, 1, 0, 0),
(2, 1, 1, 0, 0),
(3, 1, 0, 1, 1),
(21, 1, 1, 0, 0),
(22, 1, 1, 0, 0),
(23, 1, 1, 0, 0);

INSERT INTO Ranking (Content_ID, Rating_Ranking, Popularity_Ranking) VALUES
(1, 28, 66);

INSERT INTO Content (Content_ID, Title, Release_Date, Average_Rating, Description, Popularity) VALUES
(2, 'Jurassic Park', '1993-06-11', 8.2, 'An industrialist invites some experts to visit his theme park of cloned dinosaurs. After a power failure, the creatures run loose, putting everyone''s lives, including his grandchildren''s, in danger.', 282);

INSERT INTO Movie (Content_ID, Duration, Trailer) VALUES
(2, 127, 'https://www.imdb.com/video/vi177055257/?playlistId=tt0107290');

INSERT INTO GenreContent (Genre_Name, Content_ID) VALUES
('Sci-Fi', 2),
('Adventure', 2),
('Action', 2);

INSERT INTO Produced (Studio_Name, Content_ID) VALUES
('Universal Pictures', 2),
('Amblin Entertainment', 2);

INSERT INTO Person (Person_ID, Name, Age, Nationality) VALUES
(4, 'Steven Spielberg', 77, 'American'),
(5, 'Michael Crichton', 77, 'American'),
(6, 'David Koepp', 60, 'American'),
(7, 'Sam Neill', 76, 'Irish'),
(8, 'Laura Dern', 57, 'American'),
(9, 'Jeff Goldblum', 71, 'American'),
(10, 'Richard Attenborough', 90, 'British'),
(24, 'John Williams', 91, 'American'),
(25, 'Dean Cundey', 76, 'American');

INSERT INTO Actor (Person_ID) VALUES
(7), (8), (9), (10);

INSERT INTO Director (Person_ID) VALUES
(4);

INSERT INTO Writer (Person_ID) VALUES
(5), (6);

INSERT INTO Participated (Person_ID, Content_ID, Is_Actor, Is_Director, Is_Writer) VALUES
(4, 2, 0, 1, 0),
(5, 2, 0, 0, 1),
(6, 2, 0, 0, 1),
(7, 2, 1, 0, 0),
(8, 2, 1, 0, 0),
(9, 2, 1, 0, 0),
(10, 2, 1, 0, 0),
(24, 2, 0, 0, 0),
(25, 2, 0, 0, 0);

INSERT INTO Ranking (Content_ID, Rating_Ranking, Popularity_Ranking) VALUES
(2, 137, 282);

INSERT INTO Content (Content_ID, Title, Release_Date, Average_Rating, Description, Popularity) VALUES
(3, 'The Dark Knight', '2008-07-18', 9.0, 'When the menace known as the Joker wreaks havoc and chaos on the people of Gotham, Batman must accept one of the greatest psychological and physical tests of his ability to fight injustice.', 95);

INSERT INTO Movie (Content_ID, Duration, Trailer) VALUES
(3, 152, 'https://www.youtube.com/watch?v=EXeTwQWrcwY');

INSERT INTO GenreContent (Genre_Name, Content_ID) VALUES
('Action', 3),
('Crime', 3),
('Drama', 3);

INSERT INTO Produced (Studio_Name, Content_ID) VALUES
('Warner Bros. Pictures', 3),
('Legendary Pictures', 3);

INSERT INTO Person (Person_ID, Name, Age, Nationality) VALUES
(26, 'Christopher Nolan', 53, 'British'),
(27, 'Christian Bale', 50, 'British'),
(28, 'Heath Ledger', 45, 'Australian'),
(29, 'Aaron Eckhart', 56, 'American'),
(30, 'Maggie Gyllenhaal', 46, 'American'),
(31, 'Gary Oldman', 65, 'British'),
(32, 'Morgan Freeman', 87, 'American');

INSERT INTO Actor (Person_ID) VALUES
(27), (28), (29), (30), (31), (32);

INSERT INTO Director (Person_ID) VALUES
(26);

INSERT INTO Writer (Person_ID) VALUES
(26);

INSERT INTO Participated (Person_ID, Content_ID, Is_Actor, Is_Director, Is_Writer) VALUES
(26, 3, 0, 1, 1),
(27, 3, 1, 0, 0),
(28, 3, 1, 0, 0),
(29, 3, 1, 0, 0),
(30, 3, 1, 0, 0),
(31, 3, 1, 0, 0),
(32, 3, 1, 0, 0);

INSERT INTO Ranking (Content_ID, Rating_Ranking, Popularity_Ranking) VALUES
(3, 3, 95);

INSERT INTO Content (Content_ID, Title, Release_Date, Average_Rating, Description, Popularity) VALUES
(4, 'Stranger Things', '2016-07-15', 8.7, 'When a young boy disappears, his mother, a police chief and his friends must confront terrifying supernatural forces in order to get him back.', 350);

INSERT INTO Series (Content_ID, Total_Episodes, Trailer, Season_Number) VALUES
(4, 34, 'https://www.youtube.com/watch?v=b9EkMc79ZSU', 4);

INSERT INTO Season (Season_ID, Series_ID, Season_Index, Episode_Number) VALUES
(2, 4, 1, 8),
(3, 4, 2, 9),
(4, 4, 3, 8),
(5, 4, 4, 9);

INSERT INTO GenreContent (Genre_Name, Content_ID) VALUES
('Drama', 4),
('Fantasy', 4),
('Horror', 4),
('Mystery', 4);

INSERT INTO Produced (Studio_Name, Content_ID) VALUES
('Netflix Productions', 4);

INSERT INTO Person (Person_ID, Name, Age, Nationality) VALUES
(33, 'The Duffer Brothers', 40, 'American'),
(34, 'Millie Bobby Brown', 20, 'British'),
(35, 'Finn Wolfhard', 21, 'Canadian'),
(36, 'Winona Ryder', 52, 'American'),
(37, 'David Harbour', 49, 'American'),
(38, 'Gaten Matarazzo', 21, 'American');

INSERT INTO Actor (Person_ID) VALUES
(34), (35), (36), (37), (38);

INSERT INTO Director (Person_ID) VALUES
(33);

INSERT INTO Writer (Person_ID) VALUES
(33);

INSERT INTO Participated (Person_ID, Content_ID, Is_Actor, Is_Director, Is_Writer) VALUES
(33, 4, 0, 1, 1),
(34, 4, 1, 0, 0),
(35, 4, 1, 0, 0),
(36, 4, 1, 0, 0),
(37, 4, 1, 0, 0),
(38, 4, 1, 0, 0);

INSERT INTO Ranking (Content_ID, Rating_Ranking, Popularity_Ranking) VALUES
(4, 45, 350);

INSERT INTO User (User_ID, Username, Authentication, Profile_Picture) VALUES
(1, 'Rob1331', 'DEMO_ONLY_REDACTED', 'profile1.jpg'),
(2, 'golanwest', 'DEMO_ONLY_REDACTED', 'profile2.jpg'),
(3, 'AlsExGal', 'DEMO_ONLY_REDACTED', 'profile3.jpg'),
(4, 'master of the obvious', 'DEMO_ONLY_REDACTED', 'profile4.jpg'),
(5, 'Pythonman', 'DEMO_ONLY_REDACTED', 'profile5.jpg'),
(6, 'MovieLover42', 'DEMO_ONLY_REDACTED', 'profile6.jpg'),
(7, 'CinemaFan99', 'DEMO_ONLY_REDACTED', 'profile7.jpg'),
(8, 'SeriesBinger', 'DEMO_ONLY_REDACTED', 'profile8.jpg');

INSERT INTO Watchlist (User_ID, Content_ID, Added_Date, Status) VALUES
(1, 1, '2025-11-21', 'Watched'),
(2, 1, '2025-11-22', 'Plan to Watch'),
(3, 2, '2021-05-02', 'Watched'),
(4, 2, '2025-11-15', 'Plan to Watch'),
(5, 2, '2019-02-26', 'Watched'),
(1, 3, '2024-01-15', 'Watched'),
(2, 3, '2024-02-20', 'Watched'),
(3, 4, '2023-12-10', 'Watching'),
(4, 4, '2024-01-05', 'Plan to Watch'),
(5, 1, '2024-03-01', 'Paused');

INSERT INTO Review (User_ID, Content_ID, Value, Comment) VALUES
(1, 1, 10, 'I''m so glad they decided to bring Dexter back for Dexter: Resurrection because the way they ended New Blood was just awful. The original Dexter was absolutely, without a doubt, one of the best shows ever created.'),
(2, 1, 10, 'I didn''t even know they were making this show, till I saw it on my tv tonight. I was so hyped and instantly watched both episodes! After only two episodes, all the crap done in New Blood to mess up the story has already been erased.'),
(3, 2, 8, 'The biggest attraction of this film back in 1993, of course, was the realistic computer graphic animation of the dinosaurs by SGI coupled with the realistic sound effects and the good use of suspense built around them both.'),
(4, 2, 9, 'What can I say? Jurassic Park is one of the most underrated movies ever. Yes, I did say underrated. True, it is the fourth highest grossing movie ever and was a motion picture bible for eight-year-olds across the country.'),
(5, 2, 9, 'What can be said about this movie that hasn''t already been said? Who knows. We all know that this has some of the greatest special effects, even today.'),
(1, 3, 10, 'Christopher Nolan''s masterpiece! Heath Ledger''s performance as Joker is legendary and will be remembered for generations to come.'),
(2, 3, 9, 'One of the best superhero movies ever made. The pacing, acting, and storyline are all exceptional.'),
(3, 4, 8, 'Stranger Things perfectly captures the 80s nostalgia while delivering an engaging supernatural mystery.');

INSERT INTO Award (Award_ID, Name, Type) VALUES
(1, 'Best Sound', 'Oscar'),
(2, 'Best Effects, Sound Effects Editing', 'Oscar'),
(3, 'Best Effects, Visual Effects', 'Oscar'),
(4, 'Best Science Fiction Film', 'Saturn Award'),
(5, 'Best Writing', 'Saturn Award'),
(6, 'Best Supporting Actor', 'Oscar'),
(7, 'Best Sound Editing', 'Oscar'),
(8, 'Best Drama Series', 'Emmy'),
(9, 'Best Young Actor', 'Emmy');

INSERT INTO Award_Content (Award_ID, Content_ID, Year) VALUES
(1, 2, 1994),
(2, 2, 1994),
(3, 2, 1994),
(4, 2, 1994),
(5, 2, 1994),
(6, 3, 2009),
(7, 3, 2009),
(8, 4, 2017),
(9, 4, 2017);

INSERT INTO Award_Person (Award_ID, Person_ID, Year) VALUES
(5, 4, 1994),
(6, 28, 2009),
(8, 33, 2017),
(9, 34, 2017);

INSERT INTO Content (Content_ID, Title, Release_Date, Average_Rating, Description, Popularity) VALUES
(5, 'Dexter: Resurrection (Episode 1)', '2025-07-11', 9.1, 'Dexter Awakens', 66);

INSERT INTO Episode (Content_ID, Season_ID, Duration, Number) VALUES
(5, 1, 30, 1);

INSERT INTO GenreContent (Genre_Name, Content_ID) VALUES
('Crime', 5),
('Drama', 5),
('Thriller', 5);

INSERT INTO Produced (Studio_Name, Content_ID) VALUES
('Clyde Phillips Productions', 5),
('Showtime Studios', 5),
('Counterpart Studios', 5);

INSERT INTO Participated (Person_ID, Content_ID, Is_Actor, Is_Director, Is_Writer) VALUES
(1, 5, 1, 0, 0),
(2, 5, 1, 0, 0),
(3, 5, 0, 1, 1),
(21, 5, 1, 0, 0),
(22, 5, 1, 0, 0),
(23, 5, 1, 0, 0);

INSERT INTO Ranking (Content_ID, Rating_Ranking, Popularity_Ranking) VALUES
(5, 28, 66);

INSERT INTO Review (User_ID, Content_ID, Value, Comment) VALUES
(2, 5, 10, 'Great first episode!');
