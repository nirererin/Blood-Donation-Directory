INSERT INTO Location (location_id, area) VALUES
 (1,'Dhanmondi'),(2,'Mirpur'),(3,'Uttara'),(4,'Mohammadpur'),(5,'Badda'),(6,'Gulshan'),(7,'Shahbagh');
INSERT INTO Blood_Group (group_id, group_name) VALUES
 (1,'A+'),(2,'A-'),(3,'B+'),(4,'B-'),(5,'AB+'),(6,'AB-'),(7,'O+'),(8,'O-');
INSERT INTO Hospital (hospital_id, name, location_id) VALUES
 (1,'Dhaka Medical College Hospital',7),(2,'Square Hospital',1),
 (3,'United Hospital',6),(4,'Uttara Adhunik Medical College Hospital',3);
INSERT INTO Donor (donor_id, name, phone, group_id, location_id) VALUES
 (1,'Rahim Uddin','01711000001',3,1),(2,'Karim Hossain','01811000002',7,2),
 (3,'Nusrat Jahan','01911000003',1,3),(4,'Tanvir Ahmed','01611000004',8,4),
 (5,'Sadia Islam','01711000005',5,5),(6,'Farhan Rahman','01811000006',3,6),
 (7,'Mim Akter','01911000007',2,1),(8,'Imran Khan','01511000008',7,3),
 (9,'Tasnim Sultana','01711000009',4,2),(10,'Arif Chowdhury','01811000010',1,7),
 (11,'Jannat Ferdous','01911000011',7,5),(12,'Sabbir Hasan','01611000012',6,6);
-- Inserted oldest first so the trigger sets the correct last_donation_date
INSERT INTO Donation (donor_id, hospital_id, donation_date, units) VALUES
 (1,2,date('now','-300 days'),1),(2,1,date('now','-250 days'),1),
 (4,1,date('now','-200 days'),1),(1,2,date('now','-150 days'),1),
 (6,3,date('now','-120 days'),1),(3,4,date('now','-100 days'),1),
 (8,4,date('now','-80 days'),1),(2,1,date('now','-60 days'),1),
 (5,2,date('now','-45 days'),1),(10,1,date('now','-30 days'),1),
 (7,2,date('now','-20 days'),1),(4,1,date('now','-10 days'),1);
INSERT INTO Blood_Request (patient_name, group_id, hospital_id, units_needed, request_date, contact_phone, status) VALUES
 ('Mr. Alam',3,2,2,date('now','-2 days'),'01712345601','Pending'),
 ('Mrs. Begum',8,1,1,date('now','-1 days'),'01812345602','Pending'),
 ('Baby Rafi',1,3,1,date('now','-3 days'),'01912345603','Pending'),
 ('Mr. Salam',5,1,2,date('now','-20 days'),'01612345604','Fulfilled'),
 ('Ms. Rina',7,4,1,date('now'),'01512345605','Pending'),
 ('Mr. Kabir',4,2,1,date('now','-15 days'),'01712345606','Cancelled');
