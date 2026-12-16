# Movie and TV Content Database

A relational database prototype for cataloguing films, television series, and episodes, with supporting features for reviews, watchlists, awards, and rankings. The repository contains the SQLite schema, illustrative data, conceptual diagrams, and design notes; it does not contain an application or user interface.

## Project features

- Store common content details such as title, release date, description, cover reference, average rating, and popularity.
- Model films, series, seasons, and episodes. Each episode has its own `Content` record and is linked to a season.
- Associate people with content and indicate whether they acted, directed, and/or wrote it.
- Link content to multiple production studios and genres.
- Record awards associated with people or content.
- Store user reviews (scores from 0 to 10 and optional comments) and watchlist statuses: `Watched`, `Plan to Watch`, `Paused`, and `Watching`.
- Store rating and popularity ranking positions.

## Conceptual diagrams

The first diagram shows an earlier model; the second shows the refined model, including the consolidated review and watchlist-status concepts.

### Earlier model

![Earlier conceptual model](assets/diagrams/conceptual-model-v1.png)

### Refined model

![Refined conceptual model](assets/diagrams/conceptual-model-refined.png)

## Data model overview

| Domain | Tables |
| --- | --- |
| Catalogue | `Content`, `Movie`, `Series`, `Season`, `Episode` |
| People and credits | `Person`, `Actor`, `Director`, `Writer`, `Participated` |
| Production and classification | `Studio`, `Produced`, `Genre`, `GenreContent` |
| Awards | `Award`, `Award_Person`, `Award_Content` |
| User activity and rankings | `User`, `Watchlist`, `Review`, `Ranking` |

See [docs/data-model.md](docs/data-model.md) for relationships, constraints, and implementation notes.

## Repository structure

```text
.
├── assets/
│   └── diagrams/
│       ├── conceptual-model-v1.png
│       └── conceptual-model-refined.png
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   └── archive/
│       ├── schema-v1.sql
│       └── seed-v1.sql
├── docs/
│   └── data-model.md
└── README.md
```

The archived SQL files are earlier drafts. Use `database/schema.sql` and `database/seed.sql` for the current setup.

## Requirements

- SQLite 3. The command examples use the `sqlite3` CLI; an alternative using Python's standard-library `sqlite3` module is included below.

## Create and populate the database

From the repository root, use the SQLite CLI:

```bash
sqlite3 media_catalog.db < database/schema.sql
sqlite3 media_catalog.db < database/seed.sql
```

If the CLI is unavailable, Python 3 can execute both SQL scripts without additional packages:

```bash
python3 - <<'PY'
import sqlite3
from pathlib import Path

connection = sqlite3.connect("media_catalog.db")
connection.execute("PRAGMA foreign_keys = ON")
for script in ("database/schema.sql", "database/seed.sql"):
    connection.executescript(Path(script).read_text(encoding="utf-8"))
connection.close()
PY
```

Either method creates `media_catalog.db` and loads the illustrative sample dataset. To inspect it with the SQLite CLI:

```bash
sqlite3 media_catalog.db
```

Then run SQL queries such as:

```sql
PRAGMA foreign_keys = ON;
PRAGMA foreign_key_check;
SELECT COUNT(*) FROM Content;
```

SQLite foreign-key enforcement is connection-specific. Enable it on every connection that reads or modifies the database. The current schema and seed scripts have been tested together, and the seeded database passes `PRAGMA foreign_key_check`.

## Notes and limitations

- Rating, popularity, and ranking values are stored values; no triggers or application logic are included to recalculate them automatically.
- Durations in the current schema are positive integers representing minutes. Store dates consistently in ISO 8601 form (`YYYY-MM-DD`).
- `User.Authentication` and the sample records are for demonstration only. Do not use them as real credentials or as a production authentication system; production software should use a dedicated secure password-hashing design.
- The archived v1 schema is retained for reference and is not the recommended setup.
