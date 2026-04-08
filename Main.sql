CREATE DATABASE KLCityMove2025;
USE KLCityMove2025;
show tables;

CREATE TABLE Clients16 (
client_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR (100) NOT NULL,
client_type ENUM ('Individual', 'Corporate', 'Tourist','Community') NOT NULL,
contact_email VARCHAR(100),
contact_phone VARCHAR(15),
preferred_zone ENUM('Zone A', 'Zone B', 'Zone C', 'Zone D', 'Zone E', 'Zone F', 'Zone G', 'Zone H', 'Zone I'),
travel_preference VARCHAR(100),
brand_affiliation ENUM('KLCityMove Urban', 'KLCityMove Explorer','Both'),
eco_innovator BOOLEAN,
referral_points INT,
preferred_language VARCHAR(20)
);

CREATE TABLE Staff15 (
  staff_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  role VARCHAR(50),
  contact VARCHAR(50),
  performance DECIMAL(3,2),
  specialization VARCHAR(50)
);

CREATE TABLE Route15 (
route_id INT AUTO_INCREMENT PRIMARY KEY,
start_point VARCHAR(100),
end_point VARCHAR(100)
);

CREATE TABLE Service15 (
service_id INT AUTO_INCREMENT PRIMARY KEY,
sustainability_score ENUM ('Low', 'High', 'Medium'),
service_type ENUM ('Public', 'Premium', 'Autonomous'),
brand_indicator ENUM('Urban', 'Explorer', 'All')
);

CREATE TABLE TransportMode15 (
mode_id INT AUTO_INCREMENT PRIMARY KEY,
mode_name ENUM ('Public Bus', 'LRT', 'E-Scooter', 'EV Ride-hailing', 'Autonomous Micro-transit Pods'),
mode_type ENUM('Public', 'Premium', 'Autonomous'),
capacity INT,
brand_indicator ENUM('Urban', 'Explorer', 'All')
);

CREATE TABLE Referral15 (
referral_id INT AUTO_INCREMENT PRIMARY KEY,
referrer_id INT,
referee_id INT,
date_referred DATE,
FOREIGN KEY (referrer_id) REFERENCES Clients16(client_id),
FOREIGN KEY (referee_id) REFERENCES Clients16(client_id)
);

CREATE TABLE Payment15 (
payment_id INT AUTO_INCREMENT PRIMARY KEY,
client_id INT,
amount DECIMAL (8,2),
payment_date DATETIME,
payment_method ENUM ('Credit card', 'Debit card', 'E-wallet','Cash'),
payment_item ENUM('Tokenized Mobility Credits', 'Daily Pass', 'Monthly Subscription', 'Pay-to-ride Plan', 'Merchandise'),
reference VARCHAR (100),
FOREIGN KEY (client_id) REFERENCES Clients16(client_id)
);

CREATE TABLE Revenue15 (
revenue_id INT AUTO_INCREMENT PRIMARY KEY,
payment_id INT,
FOREIGN KEY (payment_id) REFERENCES Payment15 (payment_id)
);

CREATE TABLE Transportation15 (
transport_id INT AUTO_INCREMENT PRIMARY KEY,
mode_id INT,
staff_id INT,
ride_date DATETIME,
route_id INT,
dynamic_price DECIMAL(6,2),
occupancy INT,
battery_level DECIMAL (3,2),
air_purity DECIMAL (3,2),
real_time_location POINT,
traffic_condition VARCHAR (100),
FOREIGN KEY(mode_id) REFERENCES TransportMode15 (mode_id),
FOREIGN KEY (staff_id) REFERENCES Staff15(staff_id),
FOREIGN KEY (route_id) REFERENCES Route15 (route_id)
);

CREATE TABLE Ride15 (
ride_id INT AUTO_INCREMENT PRIMARY KEY,
service_id INT,
FOREIGN KEY (service_id) REFERENCES Service15 (service_id)
);

CREATE TABLE AdditionalServices15 (
service_id INT,
isAvailable BOOLEAN,
service_type ENUM ('Private Event Shuttle', 'Corporate Transport Package', 'Smart Parking Space'),
FOREIGN KEY (service_id) REFERENCES Service15 (service_id)
);

CREATE TABLE Booking19 (
booking_id INT AUTO_INCREMENT PRIMARY KEY,
client_id INT,
service_id INT,
payment_id INT,
referral_id INT,
transport_id INT,
total_price DECIMAL (6,2),
carbon_emission FLOAT,
energy_consumption FLOAT,
ev_battery_recycling_rate FLOAT,
booking_datetime DATETIME,
service_datetime DATETIME,
service_duration INT,
travel_zone ENUM ('Bukit Bintang', 'Titiwangsa', 'Lembah Pantai', 'Cheras', 'Setiawangsa', 'Bandar Tun Razak', 'Segambut', 'Seputeh', 'Kepong', 'Putrajaya', 'Cyberjaya'),
feedback_score INT,
premium_add_on ENUM ('Biometric Authentication', 'Onboard Entertainment', 'Priority Boarding'),
FOREIGN KEY (service_id) REFERENCES Service15 (service_id),
FOREIGN KEY (client_id) REFERENCES Clients16 (client_id),
FOREIGN KEY (referral_id) REFERENCES Referral15 (referral_id),
FOREIGN KEY (transport_id) REFERENCES Transportation15 (transport_id),
FOREIGN KEY (payment_id) REFERENCES Payment15 (payment_id)
);

CREATE TABLE AIModelDetails15 (
ai_model_id INT AUTO_INCREMENT PRIMARY KEY,
performance VARCHAR(100),
route_id INT,
manage_staff_id INT,
transport_id INT,
occurence_datetime_start DATETIME,
occurence_datetime_end DATETIME,
service_demand DECIMAL (3,2),
optimized_price DECIMAL (6, 2),
estimated_travel_duration FLOAT,
transport_maintenance_date DATE,
FOREIGN KEY (route_id) REFERENCES Route15 (route_id),
FOREIGN KEY (manage_staff_id) REFERENCES Staff15 (staff_id),
FOREIGN KEY (transport_id) REFERENCES Transportation15 (transport_id)
);

CREATE TABLE APIDetails15 (
api_id INT AUTO_INCREMENT PRIMARY KEY,
ai_model_id INT,
date_time DATETIME,
location VARCHAR (100),
FOREIGN KEY (ai_model_id) REFERENCES AIModelDetails15 (ai_model_id)
);

CREATE TABLE WeatherAPI17 (
  weather_api_id INT AUTO_INCREMENT PRIMARY KEY,
  api_id INT,
  temperature DECIMAL(5, 2),              
  humidity DECIMAL(5, 2),                 
  wind_speed DECIMAL(5, 2),
  weather_condition VARCHAR(100),
  participation_probability DECIMAL(4, 2), 
  air_quality_index DECIMAL(5, 2),
  FOREIGN KEY (api_id) REFERENCES APIDetails15 (api_id)
);


CREATE TABLE LocalEventCalendarAPI17 (
calendar_api_id INT AUTO_INCREMENT PRIMARY KEY,
api_id INT,
event_name VARCHAR (255),
event_type VARCHAR (255),
start_date_time DATETIME,
end_date_time DATETIME,
FOREIGN KEY (api_id) REFERENCES APIDetails15 (api_id)
);

CREATE TABLE TourismBoardAPI15 (
tourism_board_id INT AUTO_INCREMENT PRIMARY KEY,
api_id INT,
latest_price DECIMAL(6,2),
latest_regulation TEXT,
FOREIGN KEY (api_id) REFERENCES APIDetails15 (api_id)
);

CREATE TABLE CulturalEventParticipation15 (
  participation_id INT AUTO_INCREMENT PRIMARY KEY,
  staff_id INT,
  event_name VARCHAR(255),
  event_type ENUM('Cultural', 'Community', 'Educational', 'Promotional'),
  event_location VARCHAR(100),
  event_date DATE,
  feedback_score INT,
  FOREIGN KEY (staff_id) REFERENCES Staff15(staff_id)
);


CREATE TABLE StaffCertificate16 (
staff_id INT,
certificate_name VARCHAR (255),
FOREIGN KEY (staff_id) REFERENCES Staff15 (staff_id)
);

CREATE TABLE StaffSchedule15 (
service_id INT AUTO_INCREMENT PRIMARY KEY,
staff_id INT,
start_time TIME,
end_time TIME,
Day_of_week VARCHAR (100),
FOREIGN KEY (staff_id) REFERENCES Staff15 (staff_id)
);

CREATE TABLE StaffJob15 (
job_id INT AUTO_INCREMENT PRIMARY KEY,
staff_id INT,
job_scope VARCHAR (255),
FOREIGN KEY (staff_id) REFERENCES Staff15 (staff_id)
); 


CREATE TABLE Stops18 (
route_id INT,
stops VARCHAR(100),
FOREIGN KEY (route_id) REFERENCES Route15 (route_id)
);


INSERT INTO Clients16 (name, client_type, contact_email, contact_phone, preferred_zone, travel_preference, brand_affiliation, eco_innovator, referral_points, preferred_language) VALUES
('Leyna', 'Individual', 'leyna15@gmail.com', '0123456789', 'Zone A', 'Shortest', 'KLCityMove Urban', TRUE, 15, 'Tamil'),
('Pratestha', 'Tourist', 'pratestha25@gmail.com', '0177777777', 'Zone B', 'Eco Route', 'KLCityMove Explorer', TRUE, 25, 'Tamil'),
('Lohsheeny', 'Corporate', 'lohsheeny29@gmail.com', '0182165790', 'Zone A', 'Scenic', 'KLCityMove Urban', FALSE, 29, 'Tamil'),
('Priyanga', 'Tourist', 'priyanga@gmail.com', '0195642109', 'Zone A', 'Fastest', 'Both', TRUE, 16, 'English'),
('Amirul', 'Individual', 'amirul@gmail.com', '0122222222', 'Zone C', 'Fastest', 'KLCityMove Explorer', FALSE, 10, 'Malay'),
('Tanussha', 'Community', 'tanu@gmail.com', '011541906', 'Zone D', 'Fastest', 'KLCityMove Urban', TRUE, 8, 'English'),
('Batma', 'Individual', 'batma@gamul.com', '01567984218', 'Zone E', 'Fastest', 'KLCityMove Explorer', TRUE, 76, 'English'),
('Raja', 'Community', 'raja15@gmail.com', '0152479541', 'Zone D', 'Direct', 'KLCityMove Urban', FALSE, 55, 'English'),
('Andrew', 'Tourist', 'andrew@gmail.com', '0142792470', 'Zone F', 'Direct', 'Both', FALSE, 26, 'Chinese'),
('Tan', 'Individual', 'tan45@gmail.com', '01795320649', 'Zone G', 'Direct', 'KLCityMove Urban', FALSE, 12, 'Chinese'),
('Veraw', 'Corporate', 'veraw@gmail.com', '0152351975', 'Zone H', 'Direct', 'KLCityMove Explorer', TRUE, 67, 'Malay'),
('Rajan', 'Tourist', 'rajan.s@gmail.com', '0125696416', 'Zone A', 'Direct', 'KLCityMove Urban', FALSE, 15, 'Tamil'),
('Yi Zhe', 'Corporate', 'yizhe@gmail.com', '0121111111', 'Zone D', 'Comfort', 'Both', FALSE, 20, 'Chinese'),
('Amanda', 'Community', 'amanda10@gmail.com', '013222222', 'Zone I', 'Comfort', 'KLCityMove Urban', TRUE, 5, 'Chinese'),
('Kaydus', 'Tourist', 'kaydus589@gmail.com', '0122222222', 'Zone A', 'Comfort', 'KLCityMove Urban', TRUE, 12, 'Chinese'),
('Esmond', 'Individual', 'esmond@gmail.com', '0164244444', 'Zone H', 'Comfort', 'KLCityMove Explorer', FALSE, 6, 'Chinese'),
('Jonas', 'Community', 'c.jonas@gmail.com', '0157569811', 'Zone A', 'Comfort', 'KLCityMove Urban', FALSE, 40, 'Chinese'),
('Leroy', 'Corporate', 'leroy6@gmail.com', '01111111111', 'Zone A', 'Eco Route', 'Both', TRUE, 18, 'English'),
('Zhi Ying', 'Individual', 'zhiying@gmail.com', '0179065072', 'Zone B', 'Eco Route', 'KLCityMove Urban', TRUE, 40, 'Chinese'),
('Ken', 'Tourist', 'ken62@gmail.com', '0197149000', 'Zone A', 'Eco Route', 'Both', TRUE, 80, 'Chinese'),
('Mei Lin', 'Individual', 'meilin88@gmail.com', '0128881234', 'Zone F', 'Fastest', 'KLCityMove Urban', TRUE, 22, 'Chinese'),
('Ariff', 'Corporate', 'ariff_co@gmail.com', '0183322111', 'Zone B', 'Comfort', 'KLCityMove Explorer', FALSE, 18, 'Malay'),
('Hannah', 'Tourist', 'hannahT@gmail.com', '0176668888', 'Zone B', 'Eco Route', 'Both', TRUE, 36, 'English'),
('Dinesh', 'Individual', 'dinesh15@gmail.com', '0116677990', 'Zone C', 'Shortest', 'KLCityMove Urban', FALSE, 5, 'Tamil'),
('Sophia', 'Community', 'sophia@gmail.com', '0192345678', 'Zone D', 'Direct', 'KLCityMove Urban', TRUE, 13, 'English'),
('Faizal', 'Corporate', 'faizal89@corp.my', '0123456781', 'Zone E', 'Scenic', 'Both', TRUE, 30, 'Malay'),
('Elena', 'Tourist', 'elena_tour@gmail.com', '0181234567', 'Zone D', 'Scenic', 'KLCityMove Explorer', FALSE, 27, 'English'),
('Manju', 'Community', 'manju_kl@gmail.com', '0168765432', 'Zone I', 'Eco Route', 'KLCityMove Urban', TRUE, 19, 'Tamil'),
('Kai Wen', 'Corporate', 'kaiwen88@biz.my', '0199988776', 'Zone F', 'Fastest', 'KLCityMove Explorer', FALSE, 24, 'Chinese'),
('Sarah', 'Individual', 'sarah_m@gmail.com', '0111233211', 'Zone B', 'Comfort', 'Both', TRUE, 11, 'Malay'),
('Yoges', 'Tourist', 'yoges9@gmail.com', '0158889990', 'Zone G', 'Scenic', 'KLCityMove Urban', TRUE, 38, 'Tamil'),
('Bryan', 'Community', 'bryan.k@gmail.com', '0173344556', 'Zone G', 'Comfort', 'Both', FALSE, 17, 'English'),
('Jasmine', 'Individual', 'jasmine.lim@gmail.com', '0147766554', 'Zone H', 'Fastest', 'KLCityMove Explorer', TRUE, 23, 'Chinese'),
('Haikal', 'Corporate', 'haikal123@company.my', '0121122334', 'Zone A', 'Shortest', 'KLCityMove Urban', FALSE, 14, 'Malay'),
('Liyana', 'Tourist', 'liyana_trip@gmail.com', '0185566778', 'Zone H', 'Comfort', 'Both', TRUE, 45, 'Malay'),
('Navin', 'Community', 'navin_cj@gmail.com', '0161112223', 'Zone D', 'Scenic', 'KLCityMove Explorer', FALSE, 10, 'Tamil'),
('Wei Lun', 'Corporate', 'weilun@corp.my', '0133334444', 'Zone D', 'Fastest', 'KLCityMove Urban', TRUE, 21, 'Chinese'),
('Siti', 'Individual', 'siti.m@gmail.com', '0115554443', 'Zone I', 'Shortest', 'Both', FALSE, 28, 'Malay'),
('Farhana', 'Tourist', 'farhana_voyage@gmail.com', '0129090909', 'Zone E', 'Eco Route', 'KLCityMove Explorer', TRUE, 33, 'Malay'),
('Kelvin', 'Individual', 'kelvinlim@gmail.com', '0173335556', 'Zone A', 'Direct', 'KLCityMove Urban', FALSE, 16, 'Chinese');




INSERT INTO Staff15 (name, role, contact, performance, specialization) VALUES
('John Lou', 'Tour Guide', '0165438956', 4.50, 'Cultural Ambassador'),
('Farah Nur', 'Customer Support', '0185438956', 4.80, 'Dispatcher'),
('Sandra Victor', 'System Analyst', '0175438956', 4.70, 'Data Scientist'),
('Wendy Chan', 'IT Support', '0167838956', 4.60, 'Data Scientist'),
('Susan Lam', 'Operations Manager', '0165988956', 4.30, 'Data Scientist'),
('Charlet Lee', 'Admin Executive', '0165094956', 4.90, 'Dispatcher'),
('Denice Woo', 'Content Creator', '0161231956', 4.50, 'Dispatcher'),
('Rachel Lim', 'AR Developer', '0195238956', 4.20, 'Data Scientist'),
('Helen Teo', 'Driver', '0108145956', 4.70, 'Driver'),
('Annabelle Leigh', 'Content Creator', '0160835456', 4.60, 'Dispatcher'),
('Dolores Tan', 'Marketing Executive', '0165438986', 4.40, 'Dispatcher'),
('Abigail Lee', 'Logistics Officer', '0165422956', 4.80, 'Dispatcher'),
('Theodora Nancy', 'Receptionist', '0113588956', 4.30, 'Dispatcher'),
('Florence Lee', 'Software Engineer', '0198138956', 4.90, 'Data Scientist'),
('Daisy Chang', 'PR Executive', '0160964956', 4.50, 'Dispatcher'),
('Shairene Wong', 'Cleaner', '0124858956', 4.70, 'Dispatcher'),
('Melissa Chang', 'Safety Officer', '01658417956', 4.60, 'Dispatcher'),
('Victoria Tan', 'Coordinator', '0155384956', 4.40, 'Dispatcher'),
('Nancy Drew', 'Tour Photographer', '0115398956', 4.20, 'Cultural Ambassador'),
('Anand Kumar', 'Accounts Officer', '0165998956', 4.80, 'Data Scientist');




INSERT INTO Route15 (start_point, end_point) VALUES
('Dataran Merdeka', 'National Museum'),
('Armenian Street', 'Fort Cornwallis'),
('Fraser’s Hills Entrance', 'Pine Tree Trail'),
('KL Tower', 'Batik Craft Centre'),
('Zoo Entrance', 'Safari Trail End'),
('Stadthuys', 'Maritime Museum'),
('KLCC Park', 'Twin Tower Observation Deck'),
('Ipoh Railway Station', 'Birch Memorial Clock Tower'),
('Gurney Drive', 'Penang Street Food Hub'),
('Kuah Jetty', 'Langkawi Cultural Village'),
('Aquaria KLCC', 'Ocean VR Room'),
('Kilim Jetty', 'Mangrove Swamp Loop'),
('Tanah Rata', 'Boh Tea Centre'),
('Kota Kinabalu Port', 'Borneo Village'),
('Sogo Mall', 'Merdeka Square'),
('Lot 10 Mall', 'Sungei Wang Plaza'),
('Batu Caves Entrance', 'Top of Temple Stairs'),
('Pasar Seni', 'Changkat Street'),
('Istana Negara Gate', 'Royal Museum'),
('Jonker Walk', 'Melaka River Cruise Point');



INSERT INTO Service15 (sustainability_score, service_type, brand_indicator) VALUES
('Low', 'Autonomous', 'All'),
('High', 'Autonomous', 'Explorer'),
('Low', 'Premium', 'All'),
('Medium', 'Public', 'Urban'),
('High', 'Premium', 'Explorer'),
('High', 'Premium', 'Explorer'),
('Low', 'Autonomous', 'Explorer'),
('High', 'Public', 'Explorer'),
('High', 'Premium', 'Urban'),
('Low', 'Premium', 'All'),
('Low', 'Autonomous', 'Explorer'),
('High', 'Premium', 'Explorer'),
('Medium', 'Public', 'Urban'),
('High', 'Autonomous', 'Explorer'),
('Low', 'Autonomous', 'All'),
('Medium', 'Public', 'Explorer'),
('Medium', 'Autonomous', 'Urban'),
('High', 'Autonomous', 'Urban'),
('Low', 'Premium', 'Urban'),
('Medium', 'Autonomous', 'Urban');

INSERT INTO TransportMode15 (mode_name, mode_type, capacity, brand_indicator) VALUES
('Public Bus', 'Public', 40, 'Urban'),
('EV Ride-hailing', 'Premium', 6, 'Explorer'),
('Autonomous Micro-transit Pods', 'Autonomous', 10, 'All'),
('EV Ride-hailing', 'Premium', 4, 'Urban'),
('LRT', 'Public', 100, 'Explorer'),
('E-Scooter', 'Autonomous', 2, 'All'),
('LRT', 'Public', 80, 'Explorer'),
('Public Bus', 'Public', 45, 'Urban'),
('LRT', 'Public', 100, 'Urban'),
('EV Ride-hailing', 'Premium', 4, 'Urban'),
('Public Bus', 'Public', 38, 'Explorer'),
('E-Scooter', 'Autonomous', 2, 'All'),
('EV Ride-hailing', 'Autonomous', 6, 'Urban'),
('Autonomous Micro-transit Pods', 'Autonomous', 20, 'All'),
('Public Bus', 'Public', 45, 'Explorer'),
('E-Scooter', 'Public', 2, 'All'),
('EV Ride-hailing', 'Premium', 4, 'Urban'),
('EV Ride-hailing', 'Public', 6, 'Explorer'),
('E-Scooter', 'Autonomous', 3, 'All'),
('EV Ride-hailing', 'Premium', 4, 'Urban');



INSERT INTO Referral15 (referrer_id, referee_id,date_referred) VALUES
(1,2,'2025-05-27'),
(3,4,'2025-05-28'),
(5,6,'2025-05-29'),
(7,8,'2025-05-30'),
(9,10,'2025-05-31'),
(11,12,'2025-06-01'),
(13,14,'2025-06-02'),
(15,16,'2025-06-03'),
(17,18,'2025-06-04'),
(19,20,'2025-06-05'),
(1,2,'2025-06-06'),
(3,4,'2025-06-07'),
(5,6,'2025-06-08'),
(7,8,'2025-06-09'),
(9,10,'2025-06-10'),
(11,12,'2025-06-11'),
(13,14,'2025-06-12'),
(15,16,'2025-06-13'),
(17,18,'2025-06-14'),
(19,20,'2025-06-15');

INSERT INTO Payment15 (client_id,amount,payment_date,payment_method,payment_item,reference) VALUES
(1,25.00, '2025-06-01 10:15:00','E-wallet', 'Tokenized Mobility Credits', 'TXN001'),
(2,25.00, '2025-06-01 11:15:00','Credit card', 'Daily Pass', 'TXN002'),
(3,25.00, '2025-06-01 10:30:00','Debit card', 'Monthly Subscription', 'TXN003'),
(4,25.00, '2025-06-02 12:25:00','Cash', 'Pay-to-ride Plan', 'TXN004'),
(5,25.00, '2025-06-02 15:15:00','Credit card', 'Merchandise', 'TXN005'),
(6,25.00, '2025-06-02 16:45:00','Debit card', 'Merchandise','TXN006'),
(7,25.00, '2025-06-02 16:05:00','E-wallet', 'Monthly Subscription', 'TXN007'),
(8,25.00, '2025-06-03 10:25:00','Cash', 'Daily Pass','TXN008'),
(9,25.00, '2025-06-03 09:15:00','Debit card', 'Daily Pass','TXN009'),
(10,25.00, '2025-06-03 08:15:00','E-wallet', 'Tokenized Mobility Credits','TXN010'),
(11,25.00, '2025-06-04 10:24:00','Cash', 'Pay-to-ride Plan','TXN011'),
(12,25.00, '2025-06-04 12:55:00','Credit card', 'Tokenized Mobility Credits','TXN012'),
(13,25.00, '2025-06-04 13:15:00','E-wallet', 'Pay-to-ride Plan','TXN013'),
(14,25.00, '2025-06-05 10:45:00','Debit card', 'Daily Pass','TXN014'),
(15,25.00, '2025-06-05 12:25:00','Debit card', 'Daily Pass','TXN015'),
(16,25.00, '2025-06-05 17:15:00','E-wallet', 'Daily Pass','TXN016'),
(17,25.00, '2025-06-06 18:30:00','Cash', 'Pay-to-ride Plan','TXN017'),
(18,25.00, '2025-06-06 18:15:00','Debit card', 'Daily Pass','TXN018'),
(19,25.00, '2025-06-06 19:40:00','Credit card', 'Monthly Subscription','TXN019'),
(20,25.00, '2025-06-07 11:15:00','E-wallet', 'Pay-to-ride Plan','TXN020');

INSERT INTO Revenue15 (revenue_id, payment_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20);

INSERT INTO Transportation15 
(mode_id, staff_id, ride_date, route_id, dynamic_price, occupancy, battery_level, air_purity, real_time_location, traffic_condition)
VALUES
(1, 1, '2025-05-25 08:30:00', 1, 3.50, 20, 0.85, 0.90, ST_PointFromText('POINT(3.1390 101.6869)'), 'Moderate'),
(2, 2, '2025-05-26 09:00:00', 2, 18.00, 4, 0.60, 0.80, ST_PointFromText('POINT(3.1570 101.7112)'), 'Light'),
(3, 3, '2025-05-27 10:15:00', 3, 6.20, 8, 0.75, 0.88, ST_PointFromText('POINT(3.1400 101.6930)'), 'Heavy'),
(4, 4, '2025-05-28 07:45:00', 4, 12.50, 5, 0.80, 0.85, ST_PointFromText('POINT(3.1200 101.6550)'), 'Clear'),
(5, 5, '2025-05-29 08:20:00', 5, 11.20, 6, 0.90, 0.95, ST_PointFromText('POINT(3.1450 101.6800)'), 'Light'),
(6, 6, '2025-05-30 09:10:00', 6, 16.00, 2, 0.55, 0.75, ST_PointFromText('POINT(3.1300 101.6900)'), 'Heavy'),
(7, 7, '2025-05-31 08:40:00', 7, 20.00, 1, 0.45, 0.70, ST_PointFromText('POINT(3.1350 101.7000)'), 'Moderate'),
(8, 8, '2025-06-01 10:00:00', 8, 5.55, 7, 0.78, 0.88, ST_PointFromText('POINT(3.1250 101.7200)'), 'Light'),
(9, 9, '2025-06-02 09:35:00', 9, 2.50, 3, 0.88, 0.93, ST_PointFromText('POINT(3.1500 101.6900)'), 'Clear'),
(10, 10, '2025-06-03 08:10:00', 10, 6.75, 10, 0.72, 0.80, ST_PointFromText('POINT(3.1550 101.7150)'), 'Moderate'),
(1, 11, '2025-06-04 10:05:00', 11, 14.75, 12, 0.68, 0.76, ST_PointFromText('POINT(3.1410 101.6999)'), 'Heavy'),
(2, 12, '2025-06-05 08:00:00', 12, 12.43, 6, 0.70, 0.79, ST_PointFromText('POINT(3.1440 101.6890)'), 'Clear'),
(3, 13, '2025-06-06 09:45:00', 13, 4.00, 15, 0.80, 0.92, ST_PointFromText('POINT(3.1340 101.6790)'), 'Light'),
(4, 14, '2025-06-07 07:30:00', 14, 7.45, 8, 0.85, 0.94, ST_PointFromText('POINT(3.1490 101.6690)'), 'Clear'),
(5, 15, '2025-06-08 08:50:00', 15, 16.42, 4, 0.66, 0.77, ST_PointFromText('POINT(3.1600 101.6888)'), 'Moderate'),
(6, 16, '2025-06-09 09:20:00', 16, 5.55, 6, 0.74, 0.89, ST_PointFromText('POINT(3.1520 101.6777)'), 'Heavy'),
(7, 17, '2025-06-10 10:25:00', 17, 7.49, 11, 0.83, 0.91, ST_PointFromText('POINT(3.1580 101.6900)'), 'Light'),
(8, 18, '2025-06-11 08:15:00', 18, 7.51, 9, 0.79, 0.88, ST_PointFromText('POINT(3.1360 101.6980)'), 'Clear'),
(9, 19, '2025-06-12 09:50:00', 19, 12.00, 3, 0.91, 0.96, ST_PointFromText('POINT(3.1399 101.6844)'), 'Moderate'),
(10, 20, '2025-06-13 08:05:00', 20, 13.45, 5, 0.69, 0.85, ST_PointFromText('POINT(3.1430 101.6950)'), 'Heavy');


INSERT INTO Ride15 (service_id) VALUES
(9),
(3),
(20),
(6),
(18),
(7),
(1),
(5),
(14),
(10),
(2),
(15),
(12),
(13),
(8),
(4),
(11),
(17),
(19),
(16);


INSERT INTO AdditionalServices15 (service_id, isAvailable, service_type) VALUES
(1, true, 'Smart Parking Space'),
(2, false, 'Private Event Shuttle'),
(3, false, 'Corporate Transport Package'),
(4, false, 'Private Event Shuttle'),
(5, false, 'Private Event Shuttle'),
(6, true, 'Private Event Shuttle'),
(7, true, 'Corporate Transport Package'),
(8, true, 'Corporate Transport Package'),
(9, false, 'Private Event Shuttle'),
(10, false, 'Smart Parking Space'),
(11, false, 'Corporate Transport Package'),
(12, true, 'Private Event Shuttle'),
(13, true, 'Private Event Shuttle'),
(14, false, 'Smart Parking Space'),
(15, true, 'Corporate Transport Package'),
(16, true, 'Smart Parking Space'),
(17, false, 'Private Event Shuttle'),
(18, false, 'Private Event Shuttle'),
(19, false, 'Corporate Transport Package'),
(20, true, 'Smart Parking Space');

INSERT INTO Booking19 (
  client_id, service_id, referral_id, transport_id, payment_id,
  total_price, carbon_emission, energy_consumption, ev_battery_recycling_rate,
  booking_datetime, service_datetime, service_duration,
  travel_zone, feedback_score, premium_add_on) VALUES
(1, 1, 1, 1, 1, 12.50, 0.5, 1.2, 0.9, '2025-06-30 08:30:00', '2025-07-01 08:30:00', 30, 'Bukit Bintang', 8, 'Priority Boarding'),
(2, 2, 2, 2, 2, 18.00, 0.3, 1.0, 0.7, '2025-07-01 07:00:00', '2025-07-01 09:00:00', 45, 'Titiwangsa', 9, 'Onboard Entertainment'),
(3, 3, 3, 3, 3, 15.75, 0.4, 0.9, 0.6, '2025-06-29 09:30:00', '2025-07-01 09:30:00', 40, 'Cheras', 7, 'Biometric Authentication'),
(4, 4, 4, 4, 4, 20.00, 0.6, 1.1, 0.8, '2025-07-01 08:00:00', '2025-07-01 10:00:00', 50, 'Seputeh', 9, 'Priority Boarding'),
(5, 5, 5, 5, 5, 17.25, 0.2, 0.8, 0.5, '2025-06-30 10:30:00', '2025-07-01 10:30:00', 35, 'Kepong', 6, 'Onboard Entertainment'),
(6, 6, 6, 6, 6, 14.50, 0.5, 1.3, 0.7, '2025-07-01 10:53:00', '2025-07-01 11:00:00', 60, 'Cyberjaya', 10, 'Biometric Authentication'),
(7, 7, 7, 7, 7, 19.90, 0.4, 1.0, 0.6, '2025-06-30 11:30:00', '2025-07-01 11:30:00', 55, 'Putrajaya', 8, 'Priority Boarding'),
(8, 8, 8, 8, 8, 13.00, 0.3, 0.9, 0.4, '2025-06-30 12:00:00', '2025-07-01 12:00:00', 25, 'Segambut', 7, 'Onboard Entertainment'),
(9, 9, 9, 9, 9, 16.80, 0.5, 1.1, 0.9, '2025-06-30 12:30:00', '2025-07-01 12:30:00', 45, 'Setiawangsa', 9, 'Biometric Authentication'),
(10, 10, 10, 10, 10, 11.25, 0.6, 1.2, 0.8, '2025-07-01 12:00:00', '2025-07-01 13:00:00', 35, 'Lembah Pantai', 10, 'Priority Boarding'),
(11, 11, 11, 11, 11, 18.40, 0.4, 1.3, 0.7, '2025-06-30 13:30:00', '2025-07-01 13:30:00', 50, 'Bandar Tun Razak', 8, 'Onboard Entertainment'),
(12, 12, 12, 12, 12, 21.75, 0.2, 1.0, 0.5, '2025-07-01 10:00:00', '2025-07-01 14:00:00', 40, 'Cheras', 6, 'Biometric Authentication'),
(13, 13, 13, 13, 13, 15.30, 0.3, 0.8, 0.6, '2025-06-29 14:30:00', '2025-07-01 14:30:00', 30, 'Seputeh', 7, 'Priority Boarding'),
(14, 14, 14, 14, 14, 19.10, 0.5, 1.2, 0.9, '2025-07-01 11:00:00', '2025-07-01 15:00:00', 60, 'Cyberjaya', 9, 'Onboard Entertainment'),
(15, 15, 15, 15, 15, 22.00, 0.6, 1.1, 0.8, '2025-06-30 15:30:00', '2025-07-01 15:30:00', 45, 'Putrajaya', 10, 'Biometric Authentication'),
(16, 16, 16, 16, 16, 17.80, 0.4, 0.9, 0.7, '2025-07-01 15:53:00', '2025-07-01 16:00:00', 35, 'Kepong', 8, 'Priority Boarding'),
(17, 17, 17, 17, 17, 20.50, 0.3, 1.0, 0.6, '2025-06-30 16:30:00', '2025-07-01 16:30:00', 50, 'Segambut', 7, 'Onboard Entertainment'),
(18, 18, 18, 18, 18, 12.75, 0.5, 1.3, 0.9, '2025-06-30 17:00:00', '2025-07-01 17:00:00', 40, 'Setiawangsa', 9, 'Biometric Authentication'),
(19, 19, 19, 19, 19, 16.40, 0.2, 0.8, 0.5, '2025-06-30 17:30:00', '2025-07-01 17:30:00', 30, 'Bukit Bintang', 6, 'Priority Boarding'),
(20, 20, 20, 20, 20, 23.00, 0.4, 1.1, 0.7, '2025-07-01 15:00:00', '2025-07-01 18:00:00', 60, 'Lembah Pantai', 10, 'Onboard Entertainment'),
(21, 1, 1, 1, 1, 13.80, 0.4, 1.0, 0.8, '2025-07-02 08:00:00', '2025-07-03 08:30:00', 30, 'Kepong', 8, 'Onboard Entertainment'),
(22, 2, 2, 2, 2, 17.00, 0.3, 0.9, 0.7, '2025-07-02 09:15:00', '2025-07-03 09:45:00', 35, 'Cheras', 9, 'Priority Boarding'),
(23, 3, 3, 3, 3, 15.90, 0.2, 1.1, 0.5, '2025-07-02 10:00:00', '2025-07-03 10:30:00', 40, 'Kepong', 7, 'Biometric Authentication'),
(24, 4, 4, 4, 4, 19.70, 0.5, 1.0, 0.6, '2025-07-02 11:00:00', '2025-07-03 11:30:00', 50, 'Setiawangsa', 9, 'Onboard Entertainment'),
(25, 5, 5, 5, 5, 16.60, 0.6, 0.8, 0.4, '2025-07-02 12:00:00', '2025-07-03 12:30:00', 25, 'Setiawangsa', 6, 'Priority Boarding'),
(26, 6, 6, 6, 6, 21.10, 0.3, 1.2, 0.7, '2025-07-02 13:00:00', '2025-07-03 13:30:00', 60, 'Cyberjaya', 10, 'Biometric Authentication'),
(27, 7, 7, 7, 7, 14.25, 0.5, 1.3, 0.8, '2025-07-02 14:00:00', '2025-07-03 14:30:00', 45, 'Bukit Bintang', 8, 'Priority Boarding'),
(28, 8, 8, 8, 8, 12.40, 0.4, 0.9, 0.6, '2025-07-02 15:00:00', '2025-07-03 15:30:00', 35, 'Segambut', 7, 'Onboard Entertainment'),
(29, 9, 9, 9, 9, 18.50, 0.2, 1.1, 0.5, '2025-07-02 16:00:00', '2025-07-03 16:30:00', 50, 'Putrajaya', 9, 'Biometric Authentication'),
(30, 10, 10, 10, 10, 22.80, 0.5, 1.0, 0.9, '2025-07-02 17:00:00', '2025-07-03 17:30:00', 60, 'Bandar Tun Razak', 10, 'Priority Boarding'),
(31, 11, 11, 11, 11, 19.95, 0.4, 1.3, 0.8, '2025-07-03 08:00:00', '2025-07-04 08:30:00', 45, 'Bukit Bintang', 9, 'Onboard Entertainment'),
(32, 12, 12, 12, 12, 11.10, 0.3, 0.8, 0.6, '2025-07-03 09:15:00', '2025-07-04 09:45:00', 30, 'Cheras', 6, 'Biometric Authentication'),
(33, 13, 13, 13, 13, 24.00, 0.6, 1.2, 0.5, '2025-07-03 10:00:00', '2025-07-04 10:30:00', 60, 'Putrajaya', 10, 'Priority Boarding'),
(34, 14, 14, 14, 14, 13.60, 0.5, 1.1, 0.7, '2025-07-03 11:00:00', '2025-07-04 11:30:00', 30, 'Cheras', 7, 'Onboard Entertainment'),
(35, 15, 15, 15, 15, 16.75, 0.4, 1.0, 0.8, '2025-07-03 12:00:00', '2025-07-04 12:30:00', 40, 'Setiawangsa', 8, 'Biometric Authentication'),
(36, 16, 16, 16, 16, 20.20, 0.3, 1.3, 0.6, '2025-07-03 13:00:00', '2025-07-04 13:30:00', 35, 'Cyberjaya', 9, 'Priority Boarding'),
(37, 17, 17, 17, 17, 18.30, 0.6, 0.9, 0.5, '2025-07-03 14:00:00', '2025-07-04 14:30:00', 55, 'Bukit Bintang', 7, 'Onboard Entertainment'),
(38, 18, 18, 18, 18, 15.10, 0.4, 1.2, 0.9, '2025-07-03 15:00:00', '2025-07-04 15:30:00', 60, 'Segambut', 10, 'Biometric Authentication'),
(39, 19, 19, 19, 19, 17.45, 0.5, 0.8, 0.7, '2025-07-03 16:00:00', '2025-07-04 16:30:00', 40, 'Putrajaya', 9, 'Priority Boarding'),
(40, 20, 20, 20, 20, 14.85, 0.3, 1.1, 0.6, '2025-07-03 17:00:00', '2025-07-04 17:30:00', 30, 'Bandar Tun Razak', 8, 'Onboard Entertainment');
INSERT INTO AIModelDetails15 (
    performance, route_id, manage_staff_id, transport_id,
    occurence_datetime_start, occurence_datetime_end, 
    service_demand, optimized_price, estimated_travel_duration, 
    transport_maintenance_date) VALUES
('Excellent', 1, 2, 1, '2025-01-28 08:00:00', '2025-01-28 10:00:00', 0.75, 10.40, 67.3, '2025-02-15'),
('Neutral', 2, 2, 2, '2025-02-02 09:00:00', '2025-02-02 11:30:00', 0.75, 7.80, 63.4, '2025-02-20'),
('Bad', 3, 3, 6, '2025-02-24 10:15:00', '2025-02-24 12:15:00', 0.60, 15.00, 96.5, '2025-03-05'),
('Good', 4, 1, 2, '2025-03-10 11:00:00', '2025-03-10 13:30:00', 0.80, 7.00, 43.5, '2025-03-25'),
('Poor', 5, 3, 7, '2025-03-21 12:00:00', '2025-03-21 14:00:00', 0.80, 12.60, 84.5, '2025-04-01'),
('Excellent', 6, 2, 8, '2025-04-05 13:00:00', '2025-04-05 15:30:00', 0.80, 5.60, 29.0, '2025-04-15'),
('Neutral', 7, 3, 5, '2025-04-28 14:00:00', '2025-04-28 16:00:00', 0.60, 5.00, 26.0, '2025-05-10'),
('Good', 8, 3, 9, '2025-05-07 15:00:00', '2025-05-07 17:30:00', 0.60, 6.00, 36.0, '2025-05-20'),
('Poor', 9, 4, 6, '2025-06-01 16:00:00', '2025-06-01 18:30:00', 0.60, 6.00, 35.0, '2025-06-25'),
('Neutral', 10, 1, 7, '2025-06-10 17:00:00', '2025-06-10 19:00:00', 0.60, 18.00, 120.0, '2025-07-01'),
('Good', 11, 1, 11, '2025-08-05 18:00:00', '2025-08-05 20:00:00', 0.70, 3.60, 20.0, '2025-08-25'),
('Good', 12, 3, 13, '2025-09-16 19:00:00', '2025-09-16 21:00:00', 0.70, 19.20, 120.0, '2025-10-01'),
('Neutral', 13, 2, 16, '2025-10-04 20:00:00', '2025-10-04 22:30:00', 0.60, 12.00, 74.0, '2025-10-20'),
('Bad', 14, 4, 19, '2025-11-03 21:00:00', '2025-11-03 23:00:00', 0.60, 8.00, 55.0, '2025-11-20'),
('Excellent', 15, 1, 20, '2025-11-30 08:00:00', '2025-11-30 10:00:00', 0.60, 3.00, 16.0, '2025-12-10'),
('Good', 16, 5, 3, '2025-12-07 09:30:00', '2025-12-07 11:30:00', 0.60, 2.00, 9.0, '2025-12-20'),
('Neutral', 17, 5, 2, '2025-12-11 10:30:00', '2025-12-11 12:30:00', 0.85, 6.00, 38.0, '2025-12-28'),
('Poor', 18, 1, 17, '2025-12-13 11:00:00', '2025-12-13 13:00:00', 0.85, 9.00, 63.0, '2026-01-10'),
('Good', 19, 2, 14, '2025-12-20 12:00:00', '2025-12-20 14:00:00', 0.85, 10.50, 76.0, '2026-01-15'),
('Good', 20, 3, 19, '2025-12-31 13:00:00', '2025-12-31 15:00:00', 0.80, 8.40, 67.0, '2026-01-31');

INSERT INTO APIDetails15 (ai_model_id,date_time,location) VALUES
(1,'2025-06-01 08:00:00', 'KL City Center'),
(2,'2025-06-01 09:00:00', 'Bukit Bintang'),
(3,'2025-06-01 08:30:00', 'Petaling Street'),
(1,'2025-06-02 10:00:00', 'KL Sentral'),
(5,'2025-06-02 11:30:00', 'Cheras'),
(6,'2025-06-02 10:45:00', 'Mid Valley'),
(1,'2025-06-02 08:00:00', 'Ampang'),
(8,'2025-06-03 09:00:00', 'Bangsar'),
(9,'2025-06-03 07:00:00', 'Wangsa Maju'),
(10,'2025-06-03 06:00:00', 'Mont Kiara'),
(11,'2025-06-03 05:30:00', 'Damansara'),
(12,'2025-06-04 06:45:00', 'Kl Tower'),
(13,'2025-06-04 10:00:00', 'Setapak'),
(14,'2025-06-04 09:30:00', 'Titiwangsa'),
(15,'2025-06-05 08:45:00', 'Putrajaya'),
(16,'2025-06-05 10:00:00', 'Sri Petaling'),
(17,'2025-06-05 12:30:00', 'Genting Klang'),
(18,'2025-06-06 18:00:00', 'Segambut'),
(19,'2025-06-06 19:00:00', 'Cyberjaya'),
(20,'2025-06-06 08:00:00', 'Bukit Jalil');

INSERT INTO WeatherAPI17 (api_id, temperature, humidity, wind_speed, weather_condition, participation_probability, air_quality_index) VALUES
(1, 31.20, 84.50, 2.70, 'Humid and Partly Cloudy', 0.65, 55.40),
(2, 29.80, 88.10, 1.90, 'Afternoon Thunderstorm', 0.85, 60.22),
(3, 30.50, 79.00, 3.10, 'Sunny with Passing Showers', 0.40, 48.76),
(4, 32.30, 81.20, 2.00, 'Hot and Hazy', 0.10, 102.30),
(5, 28.90, 91.50, 2.80, 'Overcast and Rainy', 0.95, 65.50),
(6, 26.70, 93.10, 5.00, 'Heavy Rain with Gusts', 0.99, 72.80),
(1, 30.10, 85.00, 3.40, 'Cloudy with Intermittent Rain', 0.70, 58.10),
(2, 33.00, 77.30, 1.20, 'Scorching Sun', 0.05, 45.33),
(3, 29.40, 89.40, 4.20, 'Drizzle in the Evening', 0.60, 50.12),
(4, 31.90, 80.80, 2.90, 'Partly Cloudy', 0.30, 46.00), 	 	
(5, 27.80, 94.60, 6.10, 'Tropical Downpour', 0.98, 68.55),
(6, 30.20, 86.10, 3.00, 'High Humidity and Sun', 0.20, 51.40),
(1, 32.10, 78.00, 2.50, 'Clear Skies, Slight Haze', 0.10, 95.22),
(2, 30.00, 90.00, 3.70, 'Thunderclouds Forming', 0.80, 62.11),
(3, 28.50, 92.00, 4.50, 'Evening Thunderstorm', 0.88, 70.33),
(6, 29.60, 87.70, 1.90, 'Scattered Showers', 0.55, 59.10),
(4, 31.50, 82.40, 2.20, 'Humid and Breezy', 0.35, 52.78),
(5, 27.30, 96.20, 5.80, 'Monsoon Rainfall', 0.99, 74.88),
(1, 30.80, 84.00, 3.60, 'Sticky Heat with Light Rain', 0.50, 53.40),
(2, 32.60, 79.30, 1.40, 'Heatwave Alert', 0.02, 98.70);



INSERT INTO LocalEventCalendarAPI17 (api_id, event_name, event_type, start_date_time, end_date_time) VALUES
(7, 'Chinese New Year Day 1', 'Festive', '2025-02-10 00:00:00', '2025-02-10 23:59:59'),
(8, 'Chinese New Year Day 2', 'Festive', '2025-02-11 00:00:00', '2025-02-11 23:59:59'),
(9, 'Lion Dance Performances', 'Cultural', '2025-02-10 18:00:00', '2025-02-12 21:00:00'),
(12, 'Hari Raya Aidilfitri Day 1', 'Festive', '2025-04-10 00:00:00', '2025-04-10 23:59:59'),
(11, 'Hari Raya Aidilfitri Day 2', 'Festive', '2025-04-11 00:00:00', '2025-04-11 23:59:59'),
(10, 'Open House Celebrations', 'Cultural', '2025-04-10 10:00:00', '2025-04-10 15:00:00'),
(7, 'ASEAN Summit Opening Ceremony', 'Diplomatic', '2025-06-03 09:00:00', '2025-06-03 12:00:00'),
(8, 'ASEAN Ministerial Meetings', 'Diplomatic', '2025-06-03 14:00:00', '2025-06-05 18:00:00'),
(9, 'ASEAN Summit Closing & Gala Dinner', 'Diplomatic', '2025-06-05 19:00:00', '2025-06-05 22:00:00'),
(13, 'SEA Games Opening Ceremony', 'Sports', '2025-05-05 20:00:00', '2025-05-05 22:30:00'),
(11, 'SEA Games Athletics Finals', 'Sports', '2025-05-07 09:00:00', '2025-05-07 18:00:00'),
(12, 'SEA Games Swimming Competitions', 'Sports', '2025-05-08 08:00:00', '2025-05-08 17:00:00'),
(10, 'SEA Games Football Gold Medal Match', 'Sports', '2025-05-10 20:00:00', '2025-05-10 22:00:00'),
(9, 'SEA Games Closing Ceremony', 'Sports', '2025-05-11 19:30:00', '2025-05-11 21:30:00'),
(7, 'Malaysia Day Parade', 'National', '2025-09-16 08:00:00', '2025-09-16 10:00:00'),
(8, 'Malaysia Day Cultural Expo', 'Cultural', '2025-09-16 10:00:00', '2025-09-16 17:00:00'),
(12, 'Deepavali Festival of Lights', 'Festive', '2025-11-01 18:00:00', '2025-11-01 23:00:00'),
(13, 'Kandil Night Prayers', 'Religious', '2025-11-01 19:00:00', '2025-11-01 21:00:00'),
(14, 'Merdeka Day Parade', 'National', '2025-08-31 08:00:00', '2025-08-31 11:00:00'),
(9, 'George Town Heritage Festival', 'Cultural', '2025-07-18 10:00:00', '2025-07-27 22:00:00'),
(8, 'Rainforest World Music Festival', 'Concert', '2025-07-11 17:00:00', '2025-07-13 23:00:00'),
(10, 'Malaysia International Food Festival', 'Food', '2025-10-01 11:00:00', '2025-10-05 22:00:00');

INSERT INTO TourismBoardAPI15(api_id, latest_price, latest_regulation) VALUES
(15, 2.50, 'MRT fares capped at RM2.50 during public holidays for locals and tourists.'),
(16, 5.00, 'RapidKL day pass available; tap card required for entry.'),
(17, 1.80, 'Komuter trains offer 20% off before 7AM on weekdays.'),
(18, 12.00, 'Airport shuttle to KLIA operates hourly; e-ticket required.'),
(19, 3.50, 'Tourist hop-on-hop-off buses resume normal routes after SEA Games.'),
(20, 2.00, 'My50 travel pass available for unlimited travel across Klang Valley.'),
(15, 4.20, 'Penang Ferry fares reduced during George Town Festival.'),
(16, 10.00, 'Langkawi island bus package (Day Pass); includes beach stops.'),
(17, 6.00, 'Intercity bus to Genting Highlands available every 30 minutes.'),
(18, 3.00, 'Free shuttle from LRT stations to ASEAN Summit venues with accreditation.'),
(19, 4.80, 'Discounted Light Rail Transit during major events with Touch ‘n Go.'),
(20, 1.50, 'Students ride free in Kuching city buses with valid ID.'),
(19, 7.00, 'Borneo Express scenic rail available on weekends (Sabah).'),
(17, 8.50, 'Ferry to Tioman Island runs twice daily; bookings recommended.'),
(18, 2.70, 'Trishaw rides in Melaka monitored under new tourist safety guidelines.'),
(16, 5.50, 'Public buses in Johor operate on reduced schedule during SEA Games.'),
(15, 6.80, 'Express buses from Ipoh to Cameron Highlands offer RM2 senior discount.'),
(18, 4.00, 'Cultural shuttle loops through KL heritage sites from 10am–5pm.'),
(19, 9.90, 'Boat ride through Sarawak river villages; bookings via tourism board site.'),
(20, 3.30, 'Public monorail in KL operates extended hours during Merdeka week.');

INSERT INTO CulturalEventParticipation15 (staff_id, event_name, event_type, event_location, event_date, feedback_score) VALUES
(1, 'Batik Heritage Festival', 'Cultural', 'Kuala Lumpur', '2025-04-12', 9),
(2, 'KL Eco Cleanup Drive', 'Community', 'Titiwangsa', '2025-05-05', 8),
(3, 'Multilingual Storytelling Night', 'Educational', 'Cheras', '2025-03-18', 7),
(4, 'Green Transport Awareness Day', 'Promotional', 'Putrajaya', '2025-04-20', 10),
(5, 'Traditional Music Expo', 'Cultural', 'Bukit Bintang', '2025-05-10', 8),
(6, 'Smart Mobility Fair', 'Promotional', 'Cyberjaya', '2025-03-25', 9),
(7, 'Malay Dance Workshop', 'Cultural', 'Lembah Pantai', '2025-06-01', 7),
(8, 'Sustainable Living Talk', 'Educational', 'Seputeh', '2025-06-03', 8),
(9, 'Community Garden Launch', 'Community', 'Kepong', '2025-05-28', 9),
(10, 'EV Showcase & Test Ride', 'Promotional', 'Setiawangsa', '2025-04-15', 10),
(11, 'Eco Bazaar KL', 'Cultural', 'Segambut', '2025-06-05', 9),
(12, 'Heritage Walk & Talk', 'Educational', 'Bandar Tun Razak', '2025-06-07', 8),
(13, 'Clean Rivers Campaign', 'Community', 'Titiwangsa', '2025-05-15', 7),
(14, 'Night at the Museum', 'Cultural', 'Kuala Lumpur', '2025-04-30', 9),
(15, 'Public Transport Promo Day', 'Promotional', 'Cheras', '2025-05-22', 10),
(16, 'Zero Waste Market', 'Community', 'Cyberjaya', '2025-06-02', 8),
(17, 'Traditional Food Fest', 'Cultural', 'Bukit Bintang', '2025-05-18', 9),
(18, 'Bike to Work Campaign', 'Promotional', 'Putrajaya', '2025-05-12', 8),
(19, 'Cultural Costume Parade', 'Cultural', 'Seputeh', '2025-06-08', 9),
(20, 'Carbon Footprint Awareness Talk', 'Educational', 'Kepong', '2025-06-10', 7);

INSERT INTO StaffCertificate16 (staff_id, certificate_name) VALUES
(1, 'Certified AR Tour Guide'),
(2, 'Customer Service Excellence'),
(3, 'System Analyst Pro Level'),
(3, 'IT Troubleshooting Expert'),
(5, 'Urban Transport Manager'),
(6, 'Office Administration Cert'),
(6, 'Creative Content Specialist'),
(8, 'Tour Logistics Mastery'),
(9, 'Advanced AR Developer'),
(10, 'Professional Driving License'),
(11, 'Digital Marketing Cert'),
(11, 'Fleet Management Expert'),
(13, 'Front Desk Protocol Cert'),
(14, 'Backend Systems Engineering'),
(15, 'Public Relations Officer'),
(16, 'QA & Compliance Training'),
(17, 'Occupational Safety Cert'),
(18, 'Sanitation & Health Cert'),
(19, 'Tech Maintenance Basics'),
(20, 'Event Coordination Mastery');

INSERT INTO StaffSchedule15 (staff_id, start_time, end_time, Day_of_week) VALUES
(1, '09:00:00', '17:00:00', 'Monday'),
(2, '09:00:00', '14:00:00', 'Monday'),
(3, '09:00:00', '19:00:00', 'Tuesday'),
(4, '10:00:00', '17:00:00', 'Tuesday'),
(5, '09:00:00', '17:00:00', 'Wednesday'),
(6, '09:00:00', '12:30:00', 'Wednesday'),
(7, '08:00:00', '18:00:00', 'Thursday'),
(8, '09:00:00', '17:00:00', 'Thursday'),
(9, '09:00:00', '17:00:00', 'Friday'),
(10, '10:30:00', '18:00:00', 'Friday'),
(11, '10:30:00', '15:00:00', 'Saturday'),
(12, '10:30:00', '18:00:00', 'Saturday'),
(13, '12:30:00', '18:00:00', 'Sunday'),
(14, '10:30:00', '18:00:00', 'Sunday'),
(15, '08:30:00', '12:00:00', 'Monday'),
(16, '10:30:00', '19:00:00', 'Monday'),
(17, '10:30:00', '18:00:00', 'Tuesday'),
(18, '08:30:00', '18:00:00', 'Tuesday'),
(19, '10:30:00', '18:00:00', 'Wednesday'),
(20, '10:30:00', '18:00:00', 'Wednesday');

INSERT INTO StaffJob15 (staff_id, job_scope) VALUES
(1, 'AR City Tour Guidance and Client Interaction'),
(2, 'Customer Feedback Support and Resolution'),
(3, 'Real-time System Monitoring and Alerts'),
(4, 'Technical Issue Troubleshooting and Debugging'),
(5, 'Operations Supervision and Scheduling'),
(6, 'Administrative Booking and Documentation'),
(7, 'AR Content Design and Visual Prototyping'),
(8, 'Tour Schedule Management and Resource Allocation'),
(9, 'Augmented Reality Feature Development'),
(10, 'EV Driving and Route Navigation'),
(11, 'Digital Promotions and Online Advertising'),
(12, 'Fleet Vehicle Coordination and Dispatching'),
(13, 'Reception and Client Inquiries Handling'),
(14, 'Backend Server Maintenance and Data Handling'),
(15, 'Public Relations and External Communication'),
(16, 'Quality Assurance and Internal Auditing'),
(17, 'Site Safety and Vehicle Inspections'),
(18, 'Cleaning and Facility Maintenance'),
(19, 'AR Device Diagnostics and Repair'),
(20, 'Event and Booking Coordination Assistance');

INSERT INTO Stops18 (route_id, stops) VALUES
(1, 'KLCC'),
(1, 'Bukit Bintang'),
(2, 'Titiwangsa'),
(2, 'Chow Kit'),
(3, 'Lembah Pantai'),
(3, 'Mid Valley'),
(4, 'Cheras Sentral'),
(4, 'Sunway Velocity'),
(5, 'Setiawangsa'),
(5, 'Wangsa Maju'),
(6, 'Bandar Tun Razak'),
(6, 'Salak Selatan'),
(7, 'Segambut'),
(7, 'Mont Kiara'),
(8, 'Seputeh'),
(8, 'Thean Hou Temple'),
(9, 'Kepong Sentral'),
(9, 'Metro Prima'),
(10, 'Putrajaya Sentral'),
(10, 'IOI City Mall');


-- Part C
SELECT
    Clients16.client_id,
    Clients16.name AS client_name,
    Booking19.travel_zone,
    COUNT(Booking19.booking_id) AS total_transactions
FROM Clients16
JOIN Booking19 ON Clients16.client_id = Booking19.client_id
WHERE Clients16.client_type = 'Tourist'
GROUP BY Clients16.client_id, Clients16.name, Booking19.travel_zone
ORDER BY Booking19.travel_zone, total_transactions DESC;

SELECT
    client_type,
    name AS client_name,
    contact_email,
    contact_phone
FROM Clients16
ORDER BY client_type, name;

SELECT
    Booking19.travel_zone,
    COUNT(*) AS num_autonomous_pods,
    AVG(Booking19.ev_battery_recycling_rate) AS avg_recycling_rate
FROM Booking19
JOIN Transportation15 ON Booking19.transport_id = Transportation15.transport_id
JOIN TransportMode15 ON Transportation15.mode_id = TransportMode15.mode_id
WHERE TransportMode15.mode_name = 'Autonomous Micro-transit Pods'
GROUP BY Booking19.travel_zone;

WITH FestiveSeasons AS (
    SELECT MIN(start_date_time) AS start_festive, MAX(end_date_time) AS end_festive
    FROM LocalEventCalendarAPI17
    WHERE event_type = 'Festive'
)
SELECT
    SUM(Transportation15.dynamic_price * 1.07) AS projected_revenue_with_increase
FROM Booking19
JOIN Transportation15 ON Booking19.transport_id = Transportation15.transport_id
JOIN Service15 ON Booking19.service_id = Service15.service_id
CROSS JOIN FestiveSeasons
WHERE Service15.service_type = 'Premium'
AND Booking19.service_datetime BETWEEN FestiveSeasons.start_festive AND FestiveSeasons.end_festive;

SELECT
    Staff15.staff_id,
    Staff15.name AS staff_name,
    Staff15.role,
    Booking19.travel_zone,
    COUNT(Booking19.booking_id) AS total_rides
FROM Booking19
JOIN Transportation15 ON Booking19.transport_id = Transportation15.transport_id
JOIN Staff15 ON Transportation15.staff_id = Staff15.staff_id
WHERE YEAR(Booking19.booking_datetime) = 2025
GROUP BY Staff15.staff_id, Staff15.name, Staff15.role, Booking19.travel_zone
ORDER BY total_rides DESC;

SELECT
    Staff15.name AS data_scientist_name,
    SUM(AIModeUDetails15.optimized_price * AIModeUDetails15.service_demand) AS total_revenue
FROM AIModeUDetails15
JOIN Staff15 ON AIModeUDetails15.manage_staff_id = Staff15.staff_id
WHERE Staff15.specialization = 'Data Scientist'
    AND AIModeUDetails15.occurence_datetime_start BETWEEN '2025-12-09' AND '2025-12-20'
GROUP BY Staff15.name
ORDER BY total_revenue DESC
LIMIT 1;



-- Part D
SELECT 
  R.route_id,
  R.start_point,
  R.end_point,
  S.service_type,
  S.sustainability_score,
  COUNT(T.transport_id) AS total_rides,
  ROUND(AVG(T.battery_level), 2) AS avg_battery,
  ROUND(AVG(T.air_purity), 2) AS avg_air_purity
FROM Transportation15 T
JOIN Route15 R ON T.route_id = R.route_id
JOIN TransportMode15 M ON T.mode_id = M.mode_id
JOIN Service15 S ON S.service_type = M.mode_type
GROUP BY R.route_id, R.start_point, R.end_point, S.service_type, S.sustainability_score
ORDER BY avg_air_purity DESC;

SELECT 
  DATE(T.ride_date) AS ride_day,
  T.traffic_condition,
  COUNT(*) AS ride_count,
  ROUND(AVG(T.occupancy), 1) AS avg_occupancy,
  ROUND(AVG(T.dynamic_price), 2) AS avg_price
FROM Transportation15 T
GROUP BY ride_day, T.traffic_condition
ORDER BY ride_day, ride_count DESC;

SELECT 
  C.name AS referrer_name,
  COUNT(R.referee_id) AS referrals_made,
  SUM(C2.referral_points) AS total_referral_points
FROM Referral15 R
JOIN Clients16 C ON C.client_id = R.referrer_id
JOIN Clients16 C2 ON C2.client_id = R.referee_id
GROUP BY C.name
ORDER BY referrals_made DESC;

SELECT 
    premium_add_on,
    COUNT(*) AS total_usage,
    AVG(feedback_score) AS avg_feedback
FROM Booking19
WHERE premium_add_on IS NOT NULL
GROUP BY premium_add_on
ORDER BY avg_feedback DESC;

SELECT 
  preferred_language,
  preferred_zone,
  travel_preference,
  COUNT(*) AS client_count
FROM Clients16
GROUP BY preferred_language, preferred_zone, travel_preference
ORDER BY client_count DESC;













