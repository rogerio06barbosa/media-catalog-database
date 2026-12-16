# Data Model and Implementation Notes

## Scope

The database models a catalogue of films, series, and episodes alongside production information and user interactions. It is a schema-and-data project, not a complete application: no API, interface, or automatic ranking/review service is included.

## Entity groups

### Catalogue

- `Content` stores shared metadata: title, release date, average rating, description, cover reference, and popularity.
- `Movie` extends a content record with duration and an optional trailer.
- `Series` extends a content record with season and episode totals and an optional trailer.
- `Season` belongs to a series and has a season index and episode count.
- `Episode` references a `Content` record and a season, with its own duration and number. The `(Season_ID, Number)` pair is unique.

The content-specific tables use their `Content_ID` as both primary key and a foreign key to `Content`. This lets movies, series, and episodes share catalogue metadata while retaining type-specific fields.

### People and credits

`Person` stores basic information about a person represented in the catalogue. `Actor`, `Director`, and `Writer` identify supported contributor roles. `Participated` links a person to a content record and has separate Boolean flags for acting, directing, and writing, so a person can hold more than one role on the same content.

### Production and classification

- `Studio` stores production studio details; `Produced` links studios and content.
- `Genre` stores genre names; `GenreContent` links genres to content.
- `Award` stores award names and types. `Award_Person` and `Award_Content` associate awards with people or content and record a year.

### User activity

- `User` stores a username, an authentication field, and an optional profile-picture reference.
- `Watchlist` links users to content and records the date added and a status: `Watched`, `Plan to Watch`, `Paused`, or `Watching`.
- `Review` links a user and content item, with a score from 0 to 10 and an optional comment.
- `Ranking` stores rating- and popularity-based rank values for content.

## Constraints represented in SQL

The current schema defines, among other constraints:

- unique content titles and usernames;
- non-negative person ages and popularity values;
- average ratings and review scores in the 0–10 range;
- positive film/episode durations, season indexes, episode numbers, and ranking positions;
- an allowed-value check for watchlist statuses;
- a unique episode number within each season;
- foreign keys between catalogue, production, people, awards, and user-activity records.

SQLite only enforces foreign keys when enabled for the active connection. Set `PRAGMA foreign_keys = ON;` for every connection that performs database operations.

## Data and calculation notes

- Use ISO 8601 dates (`YYYY-MM-DD`) for consistent storage and comparison.
- Durations are stored as integer minutes in the revised schema.
- Average rating, popularity, season/episode totals, and ranking positions are stored values. The SQL files do not define triggers to derive or refresh them; an application or a future database change would need to maintain them.
- The `User.Authentication` column is not a production-ready credential design. The sample data is illustrative; never reuse sample values as real credentials. A real application should store appropriately salted password hashes and handle authentication outside this database exercise.

## SQL files

- `database/schema.sql` creates the revised schema.
- `database/seed.sql` inserts the revised illustrative dataset.
- `database/archive/schema-v1.sql` and `database/archive/seed-v1.sql` preserve the initial SQL drafts. They are historical references, not setup scripts. The initial schema currently fails during creation because its season uniqueness constraint refers to a `Season_Number` column that is not defined in that table.
