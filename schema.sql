-- Blood Donation & Donor Directory (SQLite)
PRAGMA foreign_keys = ON;

CREATE TABLE Location (
  location_id INTEGER PRIMARY KEY,
  area TEXT NOT NULL,
  city TEXT NOT NULL DEFAULT 'Dhaka'
);
CREATE TABLE Blood_Group (
  group_id INTEGER PRIMARY KEY,
  group_name TEXT NOT NULL UNIQUE
);
CREATE TABLE Hospital (
  hospital_id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  location_id INTEGER NOT NULL REFERENCES Location(location_id)
);
CREATE TABLE Donor (
  donor_id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  phone TEXT NOT NULL UNIQUE CHECK (length(phone) = 11 AND phone NOT GLOB '*[^0-9]*'),
  group_id INTEGER NOT NULL REFERENCES Blood_Group(group_id),
  location_id INTEGER NOT NULL REFERENCES Location(location_id),
  last_donation_date TEXT,
  dob TEXT NOT NULL            -- date of birth; donors must be 18 to 60 years old
);
CREATE TABLE Donation (
  donation_id INTEGER PRIMARY KEY,
  donor_id INTEGER NOT NULL REFERENCES Donor(donor_id),
  hospital_id INTEGER NOT NULL REFERENCES Hospital(hospital_id),
  donation_date TEXT NOT NULL,
  units INTEGER NOT NULL DEFAULT 1 CHECK (units = 1),  -- one bag per donation
  request_id INTEGER REFERENCES Blood_Request(request_id)  -- optional: donation made for a request
);
CREATE TABLE Blood_Request (
  request_id INTEGER PRIMARY KEY,
  patient_name TEXT NOT NULL,
  group_id INTEGER NOT NULL REFERENCES Blood_Group(group_id),
  hospital_id INTEGER NOT NULL REFERENCES Hospital(hospital_id),
  units_needed INTEGER NOT NULL CHECK (units_needed BETWEEN 1 AND 4),  -- max 4 bags per request,
  request_date TEXT NOT NULL,
  contact_phone TEXT NOT NULL CHECK (length(contact_phone) = 11 AND contact_phone NOT GLOB '*[^0-9]*'),
  status TEXT NOT NULL DEFAULT 'Pending' CHECK (status IN ('Pending','Fulfilled','Cancelled'))
);

-- Views
-- Eligible = age 18 to 60 AND (never donated OR last donation at least 90 days ago)
CREATE VIEW v_donor_directory AS
SELECT t.*,
       CASE WHEN t.age BETWEEN 18 AND 60
             AND (t.last_donation_date IS NULL OR t.last_donation_date <= date('now','-90 days'))
            THEN 1 ELSE 0 END AS eligible
FROM (SELECT d.donor_id, d.name, d.phone, d.group_id, bg.group_name, l.area, d.last_donation_date,
             CAST(strftime('%Y','now') - strftime('%Y',d.dob) - (strftime('%m-%d','now') < strftime('%m-%d',d.dob)) AS INTEGER) AS age
      FROM Donor d
      JOIN Blood_Group bg ON bg.group_id = d.group_id
      JOIN Location l ON l.location_id = d.location_id) t;

CREATE VIEW v_eligible_donors AS
SELECT * FROM v_donor_directory WHERE eligible = 1;

CREATE VIEW v_pending_requests AS
SELECT r.request_id, r.patient_name, bg.group_name, r.group_id, h.name AS hospital,
       r.units_needed, r.request_date, r.contact_phone,
       COALESCE((SELECT SUM(x.units) FROM Donation x WHERE x.request_id = r.request_id), 0) AS units_received,
       (SELECT COUNT(*) FROM v_eligible_donors e WHERE e.group_id = r.group_id) AS matching_donors
FROM Blood_Request r
JOIN Blood_Group bg ON bg.group_id = r.group_id
JOIN Hospital h ON h.hospital_id = r.hospital_id
WHERE r.status = 'Pending';

CREATE VIEW v_closed_requests AS
SELECT r.request_id, r.patient_name, bg.group_name, h.name AS hospital, r.units_needed,
       COALESCE((SELECT SUM(x.units) FROM Donation x WHERE x.request_id = r.request_id), 0) AS units_received,
       r.request_date, r.contact_phone, r.status
FROM Blood_Request r
JOIN Blood_Group bg ON bg.group_id = r.group_id
JOIN Hospital h ON h.hospital_id = r.hospital_id
WHERE r.status <> 'Pending';

-- Views for the USER account (private columns are hidden: phone, area, last donation date)
-- SQLite has no GRANT, so the website only lets a User query these two views.
-- In Oracle/MySQL: GRANT SELECT ON v_public_donors TO app_user;
CREATE VIEW v_public_donors AS
SELECT name, group_id, group_name FROM v_eligible_donors;

CREATE VIEW v_public_requests AS
SELECT r.request_id, r.patient_name, bg.group_name, h.name AS hospital, r.units_needed,
       COALESCE((SELECT SUM(x.units) FROM Donation x WHERE x.request_id = r.request_id), 0) AS units_received,
       r.status
FROM Blood_Request r
JOIN Blood_Group bg ON bg.group_id = r.group_id
JOIN Hospital h ON h.hospital_id = r.hospital_id;

-- Trigger 1: keep the donor's last donation date up to date
CREATE TRIGGER trg_update_last_donation
AFTER INSERT ON Donation
BEGIN
  UPDATE Donor SET last_donation_date = NEW.donation_date WHERE donor_id = NEW.donor_id;
END;

-- Trigger 2: when donated units reach the units needed, the request becomes Fulfilled automatically
CREATE TRIGGER trg_auto_fulfill
AFTER INSERT ON Donation
WHEN NEW.request_id IS NOT NULL
BEGIN
  UPDATE Blood_Request SET status = 'Fulfilled'
  WHERE request_id = NEW.request_id AND status = 'Pending'
    AND (SELECT SUM(units) FROM Donation WHERE request_id = NEW.request_id) >= units_needed;
END;

-- Trigger 3: a donor cannot donate again within 90 days of the last donation
CREATE TRIGGER trg_check_90_days
BEFORE INSERT ON Donation
WHEN (SELECT last_donation_date FROM Donor WHERE donor_id = NEW.donor_id) > date(NEW.donation_date, '-90 days')
BEGIN
  SELECT RAISE(ABORT, 'Donor must wait 90 days between donations');
END;

-- Trigger 4: a new donor must be 18 to 60 years old
CREATE TRIGGER trg_check_age
BEFORE INSERT ON Donor
WHEN CAST(strftime('%Y','now') - strftime('%Y',NEW.dob) - (strftime('%m-%d','now') < strftime('%m-%d',NEW.dob)) AS INTEGER) NOT BETWEEN 18 AND 60
BEGIN
  SELECT RAISE(ABORT, 'Donor age must be between 18 and 60 years');
END;

-- Trigger 5: a donation is rejected if the donor is now outside the 18-60 age range
CREATE TRIGGER trg_check_age_donation
BEFORE INSERT ON Donation
WHEN (SELECT age FROM v_donor_directory WHERE donor_id = NEW.donor_id) NOT BETWEEN 18 AND 60
BEGIN
  SELECT RAISE(ABORT, 'Donor age must be between 18 and 60 years');
END;

-- Trigger 6: one open request per person (matched by contact phone) until it is fulfilled
CREATE TRIGGER trg_one_open_request
BEFORE INSERT ON Blood_Request
WHEN EXISTS (SELECT 1 FROM Blood_Request WHERE contact_phone = NEW.contact_phone AND status = 'Pending')
BEGIN
  SELECT RAISE(ABORT, 'This person already has a pending request. A new request is allowed after it is fulfilled.');
END;
