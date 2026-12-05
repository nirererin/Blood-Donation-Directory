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
Changes made on the site (new donors, requests, donations) are saved in the browser (localStorage), so they survive a reload. They are stored per browser/device, not shared between visitors. Admin > Add Data > "Reset to sample data" restores the original data.

## Accounts (website)
- **User**: choose "User" to enter. Can see only eligible donors (name + blood group) and the requests list (no contact phone), and can post a blood request. Uses views `v_public_donors` and `v_public_requests`.
- **Admin**: choose "Admin" and enter the password. Full access: directory (phone, area, last donation date), request board, add data, SQL runner.
- SQLite has no GRANT, so the website enforces this by letting User queries touch only the public views.

## Auto-fulfil
Log a donation for a request (Admin > Add Data); when donated units reach units needed, a trigger sets the request to Fulfilled.

## Donation rules
- One bag (unit) per donation (`CHECK (units = 1)`). A request needing 2 units needs 2 donations.
- After donating, a donor is ineligible for 90 days. Trigger `trg_check_90_days` rejects a donation made within 90 days of the last one.

## Age limit
- Donors must be 18 to 60 years old (stored as date of birth). Trigger `trg_check_age` rejects a registration outside this range, and `trg_check_age_donation` rejects a donation if the donor is now outside it.
- The eligibility rule (view `v_donor_directory`) is: age 18-60 AND no donation in the last 90 days. Both the User and Admin accounts use it, so over-age or under-age donors never appear in the eligible lists.

## Request rules
- A request is for 1 to 4 bags (`CHECK (units_needed BETWEEN 1 AND 4)`).
- A person (matched by contact phone) can have only one pending request. Trigger `trg_one_open_request` blocks a new one until the earlier request is Fulfilled (a Cancelled request does not block).

## Team
- Tashin Ahmed (ID: 2024-3-60-564)
- Farhan Khan (ID: 2024-3-60-565)
- Tanmim Ahmed (ID: 2024-3-60-784)
  
Report & Presentation Slide Link- https://drive.google.com/drive/folders/1JWJDmRsNY0nk0rtg38rFTBTHGG5tyek4?usp=sharing
