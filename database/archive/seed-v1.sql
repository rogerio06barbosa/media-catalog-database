PRAGMA foreign_keys = ON;

INSERT INTO Studio (Name, Country)
SELECT 'Clyde Phillips Productions', 'USA'
UNION ALL
SELECT 'Showtime Studios', 'USA'
UNION ALL
SELECT 'Counterpart Studios', 'USA';

INSERT INTO Content (Content_ID, Title, Release_Date, Average_Rating, Description, Popularity)
SELECT
    1,
    'Dexter: Resurrection',
    '11-07-2025',
    9.1,
    'Dexter Morgan awakens from a coma and sets out for New York City, determined to find Harrison and make things right. But when Miami Metro''s Angel Batista arrives with questions, Dexter realizes his past is catching up to him fast.',
    66;

INSERT INTO Series (Content_ID, Total_Episodes, Trailer, Season_Number)
SELECT
    1,
    10,
    'https://youtu.be/84o1Q6fB20k',
    1;

INSERT INTO Season (Season_ID, Series_ID, Season_Index, Episode_Number)
SELECT
    1,
    1,
    1,
    10;

INSERT INTO Genre (Genre)
SELECT 'Crime'
UNION ALL
SELECT 'Drama'
UNION ALL
SELECT 'Thriller';

INSERT INTO GenreContent (Genre_Name, Content_ID)
SELECT 'Crime', 1
UNION ALL
SELECT 'Drama', 1
UNION ALL
SELECT 'Thriller', 1;

INSERT INTO Produced (Studio_Name, Content_ID)
SELECT 'Clyde Phillips Productions', 1
UNION ALL
SELECT 'Showtime Studios', 1
UNION ALL
SELECT 'Counterpart Studios', 1;

INSERT INTO Person (Person_ID, Name, Age, Nationality)
SELECT 1, 'Michael C. Hall', 54, 'American'
UNION ALL
SELECT 2, 'Uma Thurman', 55, 'American'
UNION ALL
SELECT 3, 'Clyde Philips', 68, 'American';

INSERT INTO Actor (Person_ID)
SELECT 1
UNION ALL
SELECT 2;

INSERT INTO Director (Person_ID)
SELECT 3;

INSERT INTO Writer (Person_ID)
SELECT 3;

INSERT INTO Participated (Person_ID, Content_ID, Is_Actor, Is_Director, Is_Writer)
SELECT 1, 1, TRUE, FALSE, TRUE
UNION ALL
SELECT 2, 1, TRUE, FALSE, TRUE
UNION ALL
SELECT 3, 1, FALSE, TRUE, TRUE;

INSERT INTO Ranking (Content_ID, Rating_Ranking, Popularity_Ranking)
SELECT 1, 28, 66;

INSERT INTO User (User_ID, Username, Authentication, Profile_Picture)
SELECT 1, 'Rob1331', 'DEMO_ONLY_REDACTED', 'profile1.jpg'
UNION ALL
SELECT 2, 'golanwest', 'DEMO_ONLY_REDACTED', 'profile2.jpg';

INSERT INTO Watchlist (User_ID, Content_ID, Added_Date, Status)
SELECT 1, 1, '21-11-2025', 'Watched'
UNION ALL
SELECT 2, 1, '22-11-2025', 'Plan to Watch';

INSERT INTO Review (User_ID, Content_ID, Value, Comment)
SELECT 1, 1, 10, 'I''m so glad the decided to bring Dexter back for Dexter: Resurrection because the way the ended New Blood was just awful. The original Dexter was absolutely, without a doubt, one of the best shows ever created. It''s a thrilling, one of a kind TV show that will keep you at the edge of your seat throughout the entire series. Michael C. Hall is perfect as Dexter and the rest of the supporting cast is just as fantastic. Yes, the ending was terrible but like Game of Thrones, Lost (or any other show with a bad final episode), a few bad episodes at the end doesn''t spoil what an overall great show it was and that''s what Dexter is...a GREAT show! The ending was so bad they brought back Dexter: New Blood to give it a better ending. Problem is the ending to that was even worse. Now, we''re back with Dexter: Resurrection and I love it. I can''t get enough of Dexter. I''ve loved having Dexter back on my tv and this show is really good overall. It''s definitely worth watching.'
UNION ALL
SELECT 2, 1, 10, 'I didn''t even know they were making this show, till I saw it on my tv tonight. I was so hyped and instantly watched both episodes! After only two episodes, all the crap done in New Blood to mess up the story has already been erased and the feel of the original show is BACK!!! The suspense, the music, the dialogue with Harry; and a few great cameo appearances! I can''t wait to see how the story(ies) unfold and how (Hopefully) Dexter doesn''t mess everything up because the writers don''t know how to not mess up a great story! It''s midnight here and I want to watch more more more! Sunday can''t come soon enough.';


INSERT INTO Studio (Name, Country)
SELECT 'Universal Pictures', 'USA'
UNION ALL
SELECT 'Amblin Entertainment', 'USA';

INSERT INTO Content (Content_ID, Title, Release_Date, Average_Rating, Description, Popularity)
SELECT
    2,
    'Jurassic Park',
    '1993-10-01',
    8.2,
    'An industrialist invites some experts to visit his theme park of cloned dinosaurs. After a power failure, the creatures run loose, putting everyone''s lives, including his grandchildren''s, in danger.',
    282;

INSERT INTO Movie (Content_ID, Duration, Trailer)
SELECT
    2,
    127,
    'https://www.imdb.com/video/vi177055257/?playlistId=tt0107290';

INSERT INTO Genre (Genre)
SELECT 'Sci-Fi';

INSERT INTO GenreContent (Genre_Name, Content_ID)
SELECT 'Sci-Fi', 2;

INSERT INTO Produced (Studio_Name, Content_ID)
SELECT 'Universal Pictures', 2
UNION ALL
SELECT 'Amblin Entertainment', 2;

INSERT INTO Person (Person_ID, Name, Age, Nationality)
SELECT 4, 'Steven Spielberg', '1946-12-18', 'American'
UNION ALL
SELECT 5, 'Michael Crichton', '1942-10-23', 'American'
UNION ALL
SELECT 6, 'David Koepp', '1963-06-09', 'American'
UNION ALL
SELECT 7, 'Sam Neill', '1947-09-14', 'Irish'
UNION ALL
SELECT 8, 'Laura Dern', '1967-02-10', 'American'
UNION ALL
SELECT 9, 'Jeffrey Lynn Goldblum', '1952-10-22', 'American'
UNION ALL
SELECT 10, 'Richard Attenborough', '1923-08-29', 'British'
UNION ALL
SELECT 11, 'Bob Peck', '1945-08-23', 'British'
UNION ALL
SELECT 12, 'Martin Ferrero', '1947-09-29', 'American'
UNION ALL
SELECT 13, 'BD Wong', '1960-10-24', 'American'
UNION ALL
SELECT 14, 'Joseph Mazzello', '1983-09-21', 'American'
UNION ALL
SELECT 15, 'Ariana Richards', '1979-09-11', 'American'
UNION ALL
SELECT 16, 'Samuel L. Jackson', '1948-12-21', 'American'
UNION ALL
SELECT 17, 'Wayne Knight', '1955-08-07', 'American'
UNION ALL
SELECT 18, 'Gerald  R. Molen', '1935-01-06', 'American'
UNION ALL
SELECT 19, 'Miguel Sandoval', '1951-11-16', 'American'
UNION ALL
SELECT 20, 'Cameron Thor', '1960-03-17', 'American';

INSERT INTO Actor (Person_ID)
SELECT 7
UNION ALL
SELECT 8
UNION ALL
SELECT 9
UNION ALL
SELECT 10
UNION ALL
SELECT 11
UNION ALL
SELECT 12
UNION ALL
SELECT 13
UNION ALL
SELECT 14
UNION ALL
SELECT 15
UNION ALL
SELECT 16
UNION ALL
SELECT 17
UNION ALL
SELECT 18
UNION ALL
SELECT 19
UNION ALL
SELECT 20;

INSERT INTO Director (Person_ID)
SELECT 4;

INSERT INTO Writer (Person_ID)
SELECT 5
UNION ALL
SELECT 6;

INSERT INTO Participated (Person_ID, Content_ID, Is_Actor, Is_Director, Is_Writer)
SELECT 4, 2, FALSE, TRUE, FALSE
UNION ALL
SELECT 5, 2, FALSE, FALSE, TRUE
UNION ALL
SELECT 6, 2, FALSE, FALSE, TRUE
UNION ALL
SELECT 7, 2, TRUE, FALSE, FALSE
UNION ALL
SELECT 8, 2, TRUE, FALSE, FALSE
UNION ALL
SELECT 9, 2, TRUE, FALSE, FALSE
UNION ALL
SELECT 10, 2, TRUE, FALSE, FALSE
UNION ALL
SELECT 11, 2, TRUE, FALSE, FALSE
UNION ALL
SELECT 12, 2, TRUE, FALSE, FALSE
UNION ALL
SELECT 13, 2, TRUE, FALSE, FALSE
UNION ALL
SELECT 14, 2, TRUE, FALSE, FALSE
UNION ALL
SELECT 15, 2, TRUE, FALSE, FALSE
UNION ALL
SELECT 16, 2, TRUE, FALSE, FALSE
UNION ALL
SELECT 17, 2, TRUE, FALSE, FALSE
UNION ALL
SELECT 18, 2, TRUE, FALSE, FALSE
UNION ALL
SELECT 19, 2, TRUE, FALSE, FALSE
UNION ALL
SELECT 20, 2, TRUE, FALSE, FALSE;

INSERT INTO Ranking (Content_ID, Rating_Ranking, Popularity_Ranking)
SELECT 2, 137, 282;

INSERT INTO User (User_ID, Username, Authentication, Profile_Picture)
SELECT 3, 'AlsExGal', 'DEMO_ONLY_REDACTED', 'profile3.jpg'
UNION ALL
SELECT 4, 'master of the obvious', 'DEMO_ONLY_REDACTED', 'profile4.jpg'
UNION ALL
SELECT 5, 'Pythonman', 'DEMO_ONLY_REDACTED', 'profile5.jpg';

INSERT INTO Watchlist (User_ID, Content_ID, Added_Date, Status)
SELECT 3, 2, '02-05-2021', 'Watched'
UNION ALL
SELECT 4, 2, '15-11-2025', 'Plan to Watch'
UNION ALL
SELECT 5, 2, '26-02-2019', 'Watched';

INSERT INTO Review (User_ID, Content_ID, Value, Comment)
SELECT 3, 2, 8, 'The biggest attraction of this film back in 1993, of course, was the realistic computer graphic animation of the dinosaurs by SGI coupled with the realistic sound effects and the good use of suspense built around them both. After I first saw this movie in the theatre 24 years ago, I laid in bed awake for hours, not from fright, but from the lingering excitement of the entire experience. Up to that time, nothing like it had ever been done on that scale. This is hard to remember when, since then, the Discovery Channel came up with the whole ""Walking with ..."" series of documentaries on dinosaurs, early man, and creatures before the dinosaur that use the same techniques that this film did, and thus people have become accustomed to this level of realism in animation both on the small and large screen. Thus with the ""shock value"" of the animation removed, this movie doesn''t seem quite as ''5-star'' as it did during its first run. The dialogue, in particular, seems a bit thin now. One aspect of the movie that still impresses me that doesn''t get much mention is the outstanding use of sound and sound effects. For example, when the T-Rex first appears in the movie, it is not just the sight of the thing that terrifies, but its tremendous roar. It is still great action adventure viewing for the entire family.'
UNION ALL
SELECT 4, 2, 9, 'What can I say? Jurassic Park is one of the most underrated movies ever. Yes, I did say underrated. True, it is the fourth highest grossing movie ever (for the time being) and was a motion picture bible for eight-year-olds across the country, but it has never been regarded as artistically superior. When, in reality, it is one of the most artistically inventive movies ever. It contains all of Spielberg''s magical strokes of genius from fantastic art direction and wonderful camera techniques to astounding technical quality ( which comes from his well known control over technology). The minor flaws of a theme park are masterfully embedded into the art direction, script etc. and the acting is superb. This is one of the only movies I''ve seen with great acting by children. Spielberg''s camera usage ranges from foreshadowing the appearance of dinosaurs with extreme up-angles to exquisitely composed scenes of the dinosaurs ''interaction'' with the characters. Aside from technical quality, Jurassic Park bears powerful social messages of human intrusion and destruction of natural environment and the self-revering nature of man. Also, it had an undeniable effect on cinema being one of the first movies to use CGI at such a large scale. However, the most ingenious aspect of the film is the portrayal of the dinosaurs as animals rather than ruthless monsters. At many times throughout the movie, the humans are portrayed as antagonists and the respect and appreciation of the dinosaurs is wonderfully developed. And, best of all, like star wars you can analyze the movie all you want or just sit back and enjoy the ride.'
UNION ALL
SELECT 5, 2, 9, 'What can be said about this movie that hasn''t already been said? Who knows. We all know that this has some of the greatest special effects, even today. Also, if there''s anything that can match the awesome T-Rex, it''s the movie''s musical score. I swear, listen to it more than once, and you''re bound to see the movie yet again, if for that sole reason. It''s that powerful. Oh sure, acting isn''t this movie''s strong suit, but who looks for acting in a Dinosaur thriller? Who?! Anyway, I think I''ve made my point. Jurassic Park: One of America''s greatest classics. Steven Spielberg created magic with this movie. If you haven''t seen it once, you haven''t seen it at all.';

INSERT INTO Award (Award_ID, Name, Type)
SELECT 1, 'Best Sound', 'Oscar'
UNION ALL
SELECT 2, 'Best Effects, Sound Effects Editing', 'Oscar'
UNION ALL
SELECT 3, 'Best Effects, Visual Effects', 'Oscar'
UNION ALL
SELECT 4, 'Best Science Fiction Film', 'Saturn Award'
UNION ALL
SELECT 5, 'Best Writing', 'Saturn Award';

INSERT INTO Award_Content (Award_ID, Content_ID, Year)
SELECT 1, 2, 1994
UNION ALL
SELECT 2, 2, 1994
UNION ALL
SELECT 3, 2, 1994
UNION ALL
SELECT 4, 2, 1994
UNION ALL
SELECT 5, 2, 1994;

INSERT INTO Award_Person (Award_ID, Person_ID, Year)
SELECT 5, 4, 1994;
