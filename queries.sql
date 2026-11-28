-- Q1: All donors with blood group and area (JOIN)
SELECT d.name, bg.group_name, l.area FROM Donor d JOIN Blood_Group bg ON bg.group_id=d.group_id JOIN Location l ON l.location_id=d.location_id ORDER BY d.name;
-- Q2: Eligible B+ donors (view)
SELECT name, phone, area, last_donation_date FROM v_eligible_donors WHERE group_name='B+';
-- Q3: Number of donors per blood group (LEFT JOIN + GROUP BY)
SELECT bg.group_name, COUNT(d.donor_id) AS donors FROM Blood_Group bg LEFT JOIN Donor d ON d.group_id=bg.group_id GROUP BY bg.group_name ORDER BY donors DESC;
-- Q4: Total units collected per hospital
SELECT h.name, SUM(dn.units) AS total_units FROM Hospital h JOIN Donation dn ON dn.hospital_id=h.hospital_id GROUP BY h.name;
-- Q5: Pending requests with number of matching eligible donors (view)
SELECT patient_name, group_name, hospital, units_needed, matching_donors FROM v_pending_requests;
-- Q6: Donors who have never donated (subquery)
SELECT name, phone FROM Donor WHERE donor_id NOT IN (SELECT donor_id FROM Donation);
-- Q7: Donors with 2 or more donations (HAVING)
SELECT d.name, COUNT(*) AS times FROM Donor d JOIN Donation dn ON dn.donor_id=d.donor_id GROUP BY d.donor_id HAVING COUNT(*)>=2;
-- Q8: Areas ranked by number of donors
SELECT l.area, COUNT(*) AS donors FROM Donor d JOIN Location l ON l.location_id=d.location_id GROUP BY l.area ORDER BY donors DESC;
-- Q9: Urgent: pending requests with NO eligible donor (NOT EXISTS)
SELECT r.patient_name, bg.group_name FROM Blood_Request r JOIN Blood_Group bg ON bg.group_id=r.group_id WHERE r.status='Pending' AND NOT EXISTS (SELECT 1 FROM v_eligible_donors e WHERE e.group_id=r.group_id);
-- Q10: INSERT a new donor (age 29, accepted)
INSERT INTO Donor (name, phone, group_id, location_id, dob) VALUES ('Sumon Das','01711999999',7,1,date('now','-29 years'));
-- Q11: UPDATE units needed for a request
UPDATE Blood_Request SET units_needed=3 WHERE request_id=1;
-- Q12: DELETE cancelled requests
DELETE FROM Blood_Request WHERE status='Cancelled';
-- Q13: Trigger demo: log a donation (1 bag), then see last_donation_date change
INSERT INTO Donation (donor_id, hospital_id, donation_date, units) VALUES (1,2,date('now'),1);
SELECT name, last_donation_date FROM Donor WHERE donor_id=1;
-- Q14: Auto-fulfil demo: Nusrat (A+) donates 1 bag at United Hospital for Baby Rafi (needs 1), status changes by itself
INSERT INTO Donation (donor_id, hospital_id, donation_date, units, request_id) VALUES (3,3,date('now'),1,3);
SELECT patient_name, units_needed, status FROM Blood_Request WHERE request_id=3;
-- Q15: What a USER can see: eligible donors (view, no phone/area/date)
SELECT * FROM v_public_donors;
-- Q16: What a USER can see: requests (view, no contact phone)
SELECT * FROM v_public_requests;
-- Q17: 90-day rule demo: Tanvir donated 10 days ago, so this is rejected with an error
INSERT INTO Donation (donor_id, hospital_id, donation_date, units) VALUES (4,1,date('now'),1);
-- Q18: Fulfilled / cancelled requests with units received (view)
SELECT patient_name, group_name, hospital, units_received, units_needed, status FROM v_closed_requests;
-- Q19: Age rule demo: a 17-year-old cannot register, this is rejected with an error
INSERT INTO Donor (name, phone, group_id, location_id, dob) VALUES ('Test Minor','01700112233',1,1,date('now','-17 years'));
-- Q20: Donor ages and eligibility (age must be 18 to 60)
SELECT name, age, group_name, eligible FROM v_donor_directory ORDER BY age DESC;
-- Q21: Shortage alert: pending requests that need more bags than eligible donors available
SELECT patient_name, group_name, (units_needed - units_received) AS still_needed, matching_donors FROM v_pending_requests WHERE matching_donors < (units_needed - units_received);
-- Q22: Request limit demo: 5 bags in one request is rejected (maximum is 4)
INSERT INTO Blood_Request (patient_name, group_id, hospital_id, units_needed, request_date, contact_phone) VALUES ('Test Patient',1,1,5,date('now'),'01700998877');
-- Q23: One open request per person demo: Mr. Alam (01712938461) already has a pending request, so this is rejected
INSERT INTO Blood_Request (patient_name, group_id, hospital_id, units_needed, request_date, contact_phone) VALUES ('Mr. Alam',3,2,1,date('now'),'01712938461');
