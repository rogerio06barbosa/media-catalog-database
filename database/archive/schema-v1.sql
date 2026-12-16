--PRAGMA foreign_keys = ON;

CREATE TABLE Studio (
    Name TEXT PRIMARY KEY NOT NULL,
    Country TEXT NOT NULL
);

CREATE TABLE Genre (
    Genre TEXT PRIMARY KEY NOT NULL
);

CREATE TABLE Person (
    Person_ID INTEGER PRIMARY KEY NOT NULL,
    Name TEXT NOT NULL,
    Age INTEGER NOT NULL CONSTRAINT MinAge CHECK (Age >= 0),
    Nationality TEXT NOT NULL
);

CREATE TABLE User (
    User_ID INTEGER PRIMARY KEY NOT NULL,
    Username TEXT NOT NULL CONSTRAINT UniqueUsername UNIQUE,
    Authentication TEXT NOT NULL,
    Profile_Picture TEXT --could be BLOB
);

CREATE TABLE Award (
    Award_ID INTEGER PRIMARY KEY NOT NULL,
    Name TEXT NOT NULL CONSTRAINT UniqueAwardName UNIQUE,
    Type TEXT NOT NULL
);

CREATE TABLE Content (
    Content_ID INTEGER PRIMARY KEY,
    Title TEXT NOT NULL CONSTRAINT UniqueContentName UNIQUE,
    Release_Date DATE NOT NULL, --Trigger to compare with current date?
    Average_Rating REAL CONSTRAINT AvgRatingRange CHECK (Average_Rating <= 10 and Average_Rating >= 0), --Trigger to calculate it
    Description TEXT,
    Cover TEXT, --BLOB
    Popularity INTEGER NOT NULL CONSTRAINT PopularityRange CHECK (Popularity >= 0) --Trigger to calculate it (Maybe could be null)
);

CREATE TABLE Movie (
    Content_ID INTEGER PRIMARY KEY NOT NULL,
    Duration TIME NOT NULL,
    Trailer TEXT,
    FOREIGN KEY (Content_ID) REFERENCES Content(Content_ID) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Series (
    Content_ID INTEGER PRIMARY KEY NOT NULL,
    Total_Episodes INTEGER NOT NULL CONSTRAINT MinTotalEp CHECK (Total_Episodes >= 0),    -- =0 because it could be already announced but not airing yet
    Trailer TEXT,
    Season_Number INTEGER NOT NULL CONSTRAINT MinSeasonNum CHECK (Season_Number > 0), -- not =0 because if announced but not aired would have 1 season with 0 episodes. Trigger to count the children
    FOREIGN KEY (Content_ID) REFERENCES Content(Content_ID) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Season (
    Season_ID INTEGER PRIMARY KEY NOT NULL,
    Series_ID INTEGER NOT NULL,
    Season_Index INTEGER NOT NULL CONSTRAINT ValidSeasonNum CHECK (Season_Index > 0),
    Episode_Number INTEGER CONSTRAINT MinEpisodeNum CHECK (Episode_Number >= 0),
    FOREIGN KEY (Series_ID) REFERENCES Series(Content_ID) ON DELETE CASCADE ON UPDATE CASCADE
    UNIQUE(Series_ID, Season_Number) -- Can't have two same number seasons
);

CREATE TABLE Episode (
    Content_ID INTEGER PRIMARY KEY NOT NULL,
    Season_ID INTEGER NOT NULL,
    Duration TIME NOT NULL, --can time be negative in sql?
    Number INTEGER NOT NULL CONSTRAINT MinEpisode CHECK (Number > 0), --Trigger to check if <Season.Episode_Number
    FOREIGN KEY (Content_ID) REFERENCES Content(Content_ID) ON DELETE CASCADE ON UPDATE CASCADE
    FOREIGN KEY (Season_ID) REFERENCES Season(Season_ID) ON DELETE CASCADE ON UPDATE CASCADE
    CONSTRAINT NoRepeatEp UNIQUE(Season_ID, Number) -- Should prevent repeat episode numbers for same season
);

CREATE TABLE Ranking (
    Content_ID INTEGER PRIMARY KEY NOT NULL,
    Rating_Ranking INTEGER CONSTRAINT MinRating CHECK (Rating_Ranking > 0),    --Trigger to make it less than number of contents and to calculate it
    Popularity_Ranking INTEGER NOT NULL CONSTRAINT MinPopularity CHECK (Popularity_Ranking > 0), --Trigger to make it less than number of contents and to calculate it
    FOREIGN KEY (Content_ID) REFERENCES Content(Content_ID) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Produced (
    Studio_Name TEXT NOT NULL,
    Content_ID INTEGER NOT NULL,
    PRIMARY KEY (Studio_Name, Content_ID),
    FOREIGN KEY (Studio_Name) REFERENCES Studio(Name) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (Content_ID) REFERENCES Content(Content_ID) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE GenreContent (
    Genre_Name TEXT NOT NULL,
    Content_ID INTEGER NOT NULL,
    PRIMARY KEY (Genre_Name, Content_ID),
    FOREIGN KEY (Genre_Name) REFERENCES Genre(Name) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (Content_ID) REFERENCES Content(Content_ID) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Writer (
    Person_ID INTEGER PRIMARY KEY NOT NULL,
    FOREIGN KEY (Person_ID) REFERENCES Person(Person_ID) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Actor (
    Person_ID INTEGER PRIMARY KEY NOT NULL,
    FOREIGN KEY (Person_ID) REFERENCES Person(Person_ID) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Director (
    Person_ID INTEGER PRIMARY KEY NOT NULL,
    FOREIGN KEY (Person_ID) REFERENCES Person(Person_ID) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Participated (
    Person_ID INTEGER NOT NULL,
    Content_ID INTEGER NOT NULL,
    Is_Actor BOOLEAN DEFAULT FALSE NOT NULL,
    Is_Director BOOLEAN DEFAULT FALSE NOT NULL,
    Is_Writer BOOLEAN DEFAULT FALSE NOT NULL,
    PRIMARY KEY (Person_ID, Content_ID),
    FOREIGN KEY (Person_ID) REFERENCES Person(Person_ID) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (Content_ID) REFERENCES Content(Content_ID) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Award_Person (
    Award_ID INTEGER NOT NULL,
    Person_ID INTEGER NOT NULL,
    Year INTEGER NOT NULL, --Trigger to check if higher than person birth
    PRIMARY KEY (Award_ID),
    FOREIGN KEY (Award_ID) REFERENCES Award(Award_ID) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (Person_ID) REFERENCES Person(Person_ID) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Award_Content (
    Award_ID INTEGER NOT NULL,
    Content_ID INTEGER NOT NULL,
    Year INTEGER NOT NULL, --Trigger to check if higher than content release
    PRIMARY KEY (Award_ID),
    FOREIGN KEY (Award_ID) REFERENCES Award(Award_ID) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (Content_ID) REFERENCES Content(Content_ID) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Watchlist (
    User_ID INTEGER NOT NULL,
    Content_ID INTEGER NOT NULL,
    Added_Date DATE NOT NULL, --Trigger to check if higher than release
    Status TEXT NOT NULL CONSTRAINT ValidStatus CHECK (Status = 'Watched' or Status = 'Plan to Watch' or Status = 'Paused' or Status = 'Watching') DEFAULT 'Plan to Watch', -- maybe change default
    PRIMARY KEY (User_ID, Content_ID),
    FOREIGN KEY (User_ID) REFERENCES User(User_ID) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (Content_ID) REFERENCES Content(Content_ID) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Review (
    User_ID INTEGER NOT NULL,
    Content_ID INTEGER NOT NULL,
    Value INTEGER NOT NULL CONSTRAINT ValueRange CHECK (Value >= 0 and Value <= 10),
    Comment TEXT,
    PRIMARY KEY (User_ID, Content_ID),
    FOREIGN KEY (User_ID) REFERENCES User(User_ID) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (Content_ID) REFERENCES Content(Content_ID) ON DELETE CASCADE ON UPDATE CASCADE
);
