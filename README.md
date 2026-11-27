# Blood Donation & Donor Directory (CSE 302 Mini Project)

SQLite database + static website (runs real SQL in the browser via sql.js).

## Files
- `schema.sql`: tables, 3 views, 1 trigger
- `data.sql`: sample Dhaka data
- `queries.sql`: 13 demo queries (`-- Qn:` marks each query)
- `index.html`: website (directory, request board, add forms, SQL runner)

## Open the database
- DB Browser for SQLite or CLI: `sqlite3 blood.db < schema.sql && sqlite3 blood.db < data.sql`
- Then run `queries.sql` (or paste queries one by one).

## Website
Hosted with GitHub Pages: Settings > Pages > Deploy from branch `main` / root.
Locally, serve over HTTP (`python -m http.server`); opening the file directly will not load the .sql files.
Changes made on the site live only in the browser session (reload resets the data).

## Team
Add names, IDs, and report/slides links here.
