INSERT INTO Location (location_id, area) VALUES
 (1,'Dhanmondi'),(2,'Mirpur'),(3,'Uttara'),(4,'Mohammadpur'),(5,'Badda'),(6,'Gulshan'),(7,'Shahbagh'),
 (8,'Banani'),(9,'Farmgate'),(10,'Khilgaon'),(11,'Motijheel'),(12,'Mohakhali'),(13,'Bashundhara R/A');
INSERT INTO Blood_Group (group_id, group_name) VALUES
 (1,'A+'),(2,'A-'),(3,'B+'),(4,'B-'),(5,'AB+'),(6,'AB-'),(7,'O+'),(8,'O-');
INSERT INTO Hospital (hospital_id, name, location_id) VALUES
 (1,'Dhaka Medical College Hospital',7),(2,'Square Hospital',1),(3,'United Hospital',6),
 (4,'Uttara Adhunik Medical College Hospital',3),(5,'Evercare Hospital Dhaka',13),
 (6,'BSMMU (Bangabandhu Sheikh Mujib Medical University)',7),(7,'Labaid Specialized Hospital',1),
 (8,'Mugda Medical College Hospital',10),(9,'Green Life Medical College Hospital',9);
INSERT INTO Donor (donor_id, name, phone, group_id, location_id, dob) VALUES
 (1,'Rahim Uddin','01711482930',3,1,date('now','-34 years','-27 days')),(2,'Karim Hossain','01819356027',7,2,date('now','-41 years','-44 days')),
 (3,'Nusrat Jahan','01924718305',1,3,date('now','-27 years','-61 days')),(4,'Tanvir Ahmed','01637029481',8,4,date('now','-23 years','-78 days')),
 (5,'Sadia Islam','01742965130',5,5,date('now','-30 years','-95 days')),(6,'Farhan Rahman','01856031794',3,6,date('now','-38 years','-112 days')),
 (7,'Mim Akter','01967418250',2,1,date('now','-21 years','-129 days')),(8,'Imran Khan','01573290846',7,3,date('now','-45 years','-146 days')),
 (9,'Tasnim Sultana','01788104593',4,2,date('now','-29 years','-163 days')),(10,'Arif Chowdhury','01815627039',1,7,date('now','-52 years','-180 days')),
 (11,'Jannat Ferdous','01932580174',7,5,date('now','-25 years','-197 days')),(12,'Sabbir Hasan','01649371528',6,6,date('now','-36 years','-214 days')),
 (13,'Shafiqul Islam','01715234781',1,8,date('now','-48 years','-231 days')),(14,'Nabila Rahman','01822345692',7,9,date('now','-26 years','-248 days')),
 (15,'Mahfuz Alam','01933456703',3,10,date('now','-33 years','-265 days')),(16,'Ruhul Amin','01644567814',8,11,date('now','-58 years','-282 days')),
 (17,'Fariha Tabassum','01755678925',5,12,date('now','-31 years','-299 days')),(18,'Zahid Hasan','01866789036',2,13,date('now','-19 years','-16 days')),
 (19,'Sumaiya Akter','01977890147',4,1,date('now','-22 years','-33 days')),(20,'Rakibul Karim','01588901258',7,2,date('now','-36 years','-50 days')),
 (21,'Lamia Chowdhury','01799012369',1,6,date('now','-28 years','-67 days')),(22,'Nayeem Hossain','01811123470',5,3,date('now','-40 years','-84 days'));
-- Sabbir has since passed the age limit (now 63), so he is no longer eligible
UPDATE Donor SET dob = date('now','-63 years','-20 days') WHERE donor_id = 12;
-- Five more donors: age 60 (upper limit), age 18 (lower limit), rare O-, AB+ pair for a 2-unit request
INSERT INTO Donor (donor_id, name, phone, group_id, location_id, dob) VALUES
 (23,'Hasina Begum','01744890123',1,11,date('now','-60 years','-3 days')),
 (24,'Ayman Sharif','01859302174',7,12,date('now','-18 years','-5 days')),
 (25,'Dr. Tahsin Mahmud','01931846275',3,1,date('now','-29 years','-100 days')),
 (26,'Rubaiyat Kabir','01625073819',5,8,date('now','-35 years','-60 days')),
 (27,'Maliha Prova','01776412908',8,8,date('now','-24 years','-200 days'));

-- Requests first (all start Pending, except cancelled ones); the auto-fulfil trigger closes the fulfilled ones
INSERT INTO Blood_Request (request_id, patient_name, group_id, hospital_id, units_needed, request_date, contact_phone, status) VALUES
 (1,'Mr. Alam',3,2,2,date('now','-2 days'),'01712938461','Pending'),
 (2,'Mrs. Begum',8,1,1,date('now','-1 days'),'01834729105','Pending'),
 (3,'Baby Rafi',1,3,1,date('now','-3 days'),'01915038276','Pending'),
 (4,'Mr. Salam',5,1,2,date('now','-40 days'),'01626481937','Pending'),
 (5,'Ms. Rina',7,4,1,date('now'),'01507293846','Pending'),
 (6,'Mr. Kabir',4,2,1,date('now','-15 days'),'01729183650','Cancelled'),
 (7,'Mrs. Shirin Sultana',2,5,1,date('now','-4 days'),'01841750392','Pending'),
 (8,'Master Sakib',5,6,2,date('now','-5 days'),'01938274051','Pending'),
 (9,'Mr. Habibur Rahman',7,7,3,date('now','-6 days'),'01674920385','Pending'),
 (10,'Mrs. Rokeya Begum',3,8,1,date('now','-25 days'),'01753091827','Pending'),
 (11,'Mr. Anwar Hossain',1,9,2,date('now','-30 days'),'01819465203','Pending'),
 (12,'Ms. Tahmina Akter',8,3,1,date('now','-12 days'),'01922817304','Cancelled'),
 (13,'Mr. Delwar Hossain',4,1,1,date('now','-7 days'),'01635748291','Pending'),
 (14,'Baby Ayaan',7,2,1,date('now','-8 days'),'01788520143','Pending'),
 (15,'Mrs. Parveen Akhter',6,5,1,date('now','-10 days'),'01846391720','Pending'),
 (16,'Mr. Jamal Uddin',1,2,1,date('now','-9 days'),'01993057418','Pending');
-- Donations, oldest first (keeps the 90-day rule and last-donation trigger correct). 1 bag each.
INSERT INTO Donation (donor_id, hospital_id, donation_date, units, request_id) VALUES
 (1,2,date('now','-300 days'),1,NULL),(2,1,date('now','-250 days'),1,NULL),
 (4,1,date('now','-200 days'),1,NULL),(20,3,date('now','-170 days'),1,NULL),
 (1,2,date('now','-150 days'),1,NULL),(16,1,date('now','-140 days'),1,NULL),
 (6,3,date('now','-120 days'),1,NULL),(3,4,date('now','-100 days'),1,NULL),
 (8,4,date('now','-80 days'),1,NULL),(2,1,date('now','-60 days'),1,NULL),
 (5,1,date('now','-38 days'),1,4),(17,1,date('now','-35 days'),1,4),
 (10,1,date('now','-30 days'),1,NULL),
 (13,9,date('now','-28 days'),1,11),(21,9,date('now','-27 days'),1,11),
 (15,8,date('now','-23 days'),1,10),(7,2,date('now','-20 days'),1,NULL),
 (4,1,date('now','-10 days'),1,NULL),(14,2,date('now','-6 days'),1,14);
-- Five more requests: a 3-unit rare B- request (more needed than donors), a 2-unit O- request,
-- a cancelled one, a fulfilled one, and a partly received one (Mr. Habibur Rahman, 1 of 3)
INSERT INTO Blood_Request (request_id, patient_name, group_id, hospital_id, units_needed, request_date, contact_phone, status) VALUES
 (17,'Mr. Faruk Ahmed',3,7,1,date('now','-6 days'),'01710382946','Pending'),
 (18,'Baby Tanisha',8,5,2,date('now'),'01847205139','Pending'),
 (19,'Mrs. Nasrin Jahan',1,7,1,date('now','-11 days'),'01961738204','Cancelled'),
 (20,'Mr. Shahidul Islam',4,2,3,date('now','-1 days'),'01523849061','Pending'),
 (21,'Ms. Anika Tabassum',2,8,1,date('now','-2 days'),'01794016385','Pending');
INSERT INTO Donation (donor_id, hospital_id, donation_date, units, request_id) VALUES
 (25,7,date('now','-5 days'),1,17),
 (24,7,date('now','-3 days'),1,9);
