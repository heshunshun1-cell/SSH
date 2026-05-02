DROP TABLE IF EXISTS trial_official CASCADE;
DROP TABLE IF EXISTS athlete_trial CASCADE;
DROP TABLE IF EXISTS athlete_package CASCADE;
DROP TABLE IF EXISTS travel_stipend_registration CASCADE;
DROP TABLE IF EXISTS sponsorship_payment CASCADE;
DROP TABLE IF EXISTS athlete_image CASCADE;
DROP TABLE IF EXISTS equipment CASCADE;
DROP TABLE IF EXISTS amateur CASCADE;
DROP TABLE IF EXISTS professional CASCADE;
DROP TABLE IF EXISTS trial CASCADE;
DROP TABLE IF EXISTS official CASCADE;
DROP TABLE IF EXISTS medical_package CASCADE;
DROP TABLE IF EXISTS athlete CASCADE;

CREATE TABLE athlete (
     athlete_id       INTEGER PRIMARY KEY,
	 first_name       VARCHAR(50) NOT NULL,
	 last_name        VARCHAR(50) NOT NULL,
	 dob              DATE NOT NULL,
	 height           NUMERIC(5, 2) NOT NULL CHECK(height > 0),
	 weight           NUMERIC(5, 2) NOT NULL CHECK(weight > 0),
	 nationality      VARCHAR(50) NOT NULL,
	 mobile           VARCHAR(20) NOT NULL,
	 email            VARCHAR(100) NOT NULL UNIQUE,
	 passport_no      VARCHAR(30) NOT NULL UNIQUE,
	 bio              TEXT NOT NULL
);


CREATE TABLE professional (
     athlete_id INTEGER PRIMARY KEY,
	 CONSTRAINT fk_professional_athlete
	 FOREIGN KEY (athlete_id)
	 REFERENCES athlete(athlete_id)
	 ON DELETE CASCADE
);


CREATE TABLE amateur(
     athlete_id       INTEGER PRIMARY KEY,
	 club_name        VARCHAR(100) NOT NULL,
	 club_location    VARCHAR(100) NOT NULL,
	 CONSTRAINT fk_amateur_athlete
	 FOREIGN KEY (athlete_id)
	 REFERENCES athlete(athlete_id)
	 ON DELETE CASCADE
);

CREATE TABLE medical_package (
     package_id       INTEGER PRIMARY KEY,
	 package_name     VARCHAR(100) NOT NULL UNIQUE,
	 description      TEXT NOT NULL
);


CREATE TABLE athlete_package (
     athlete_id       INTEGER NOT NULL,
	 package_id       INTEGER NOT NULL,
	 PRIMARY KEY (athlete_id, package_id),
	 CONSTRAINT fk_athlete_package_professional
	 FOREIGN KEY (athlete_id)
	 REFERENCES professional(athlete_id)
	 ON DELETE CASCADE,
	 CONSTRAINT fk_athlete_package_package
	 FOREIGN KEY (package_id)
	 REFERENCES medical_package(package_id)
	 ON DELETE CASCADE
);


CREATE TABLE athlete_image (
     image_id         INTEGER PRIMARY KEY,
	 athlete_id       INTEGER NOT NULL,
	 image_url        VARCHAR(255) NOT NULL,
	 CONSTRAINT fk_athlete_image_athlete
	 FOREIGN KEY (athlete_id)
	 REFERENCES athlete(athlete_id)
	 ON DELETE CASCADE
);


CREATE TABLE equipment (
     equipment_id     INTEGER PRIMARY KEY,
	 athlete_id       INTEGER NOT NULL,
	 equip_name       VARCHAR(100) NOT NULL,
	 manufacturer     VARCHAR(100) NOT NULL,
	 model            VARCHAR(100) NOT NULL,
	 year             INTEGER NOT NULL CHECK(year >= 1900 AND year <= 2100),
	 mechanical_condition VARCHAR(20) NOT NULL 
	 CHECK (mechanical_condition IN ('poor', 'fair', 'good', 'very good', 'excellent')),
	 CONSTRAINT fk_mechanical_condition_athlete
	 FOREIGN KEY (athlete_id)
	 REFERENCES athlete(athlete_id)
	 ON DELETE CASCADE
);

CREATE TABLE official (
     official_id      INTEGER PRIMARY KEY,
	 full_name        VARCHAR(100) NOT NULL,
	 email            VARCHAR(100) NOT NULL UNIQUE,
	 mobile           VARCHAR(20)  NOT NULL,
	 specialty_cert   VARCHAR(100) NOT NULL
);

CREATE TABLE trial (
     trial_id         INTEGER PRIMARY KEY,
     trial_date       DATE NOT NULL,
     trial_time       TIME NOT NULL,
	 performance_data TEXT NOT NULL,
	 winner_id        INTEGER,
	 CONSTRAINT fk_trial_winner
	 FOREIGN KEY (winner_id)
	 REFERENCES athlete(athlete_id)
	 ON DELETE SET NULL
);

	 
CREATE TABLE athlete_trial (
     athlete_id       INTEGER NOT NULL,
	 trial_id         INTEGER NOT NULL,
	 PRIMARY KEY (athlete_id, trial_id),
	 CONSTRAINT fk_athlete_trial_athlete
	 FOREIGN KEY (athlete_id)
	 REFERENCES athlete(athlete_id)
	 ON DELETE CASCADE,
	 CONSTRAINT fk_athlete_trial_trial
	 FOREIGN KEY (trial_id)
	 REFERENCES trial(trial_id)
	 ON DELETE CASCADE
);


CREATE TABLE trial_official (
     trial_id        INTEGER NOT NULL,
	 official_id     INTEGER NOT NULL,
	 PRIMARY KEY (trial_id, official_id),
	 CONSTRAINT fk_trial_official_trial
	 FOREIGN KEY (trial_id)
	 REFERENCES trial(trial_id)
	 ON DELETE CASCADE,
	 CONSTRAINT fk_trial_official_official
	 FOREIGN KEY (official_id)
	 REFERENCES official(official_id)
	 ON DELETE CASCADE
);


CREATE TABLE sponsorship_payment (
     payment_id      INTEGER PRIMARY KEY,
	 athlete_id      INTEGER NOT NULL,
	 amount          NUMERIC(10, 2) NOT NULL CHECK (amount >= 0),
	 payment_date    DATE NOT NULL,
	 sponsor_type    VARCHAR(20) NOT NULL 
	 CHECK (sponsor_type IN ('corporate', 'government', 'private')),
	 CONSTRAINT fk_sponsorship_payment_athlete
	 FOREIGN KEY (athlete_id)
	 REFERENCES athlete(athlete_id)
	 ON DELETE CASCADE
);


CREATE TABLE travel_stipend_registration (
     athlete_id     INTEGER NOT NULL,
	 signing_date   DATE NOT NULL,
	 base           NUMERIC(10, 2) NOT NULL CHECK (base >= 0),
     bonus          NUMERIC(10, 2) NOT NULL CHECK (bonus >= 0),
	 housing_cost   NUMERIC(10, 2) NOT NULL CHECK (housing_cost >= 0),
	 final_stipend  NUMERIC(10, 2) GENERATED ALWAYS AS (base + bonus - housing_cost) STORED,
	 PRIMARY KEY (athlete_id, signing_date),
	 CONSTRAINT fk_travel_stipend_athlete
	 FOREIGN KEY (athlete_id)
	 REFERENCES athlete(athlete_id)
	 ON DELETE CASCADE	 
);


INSERT INTO athlete (athlete_id, first_name, last_name, dob, height, weight, nationality, mobile, email, passport_no, bio)
VALUES
(1, 'Liam', 'Chen', '2000-05-12', 180.00, 72.00, 'Australia', '0400000001', 'liam@example.com', 'P1234567', 'Professional middle-distance runner.'),
(2, 'Mia', 'Zhang', '2002-03-18', 168.00, 58.00, 'China',  '0400000002', 'mia@example.com', 'P2345678', 'Amateur cyclist preparing for trials.');

INSERT INTO professional (athlete_id)
VALUES
(1);

INSERT INTO amateur (athlete_id, club_name, club_location)
VALUES
(2, 'Sydney Cycling Club', 'Sydney');

INSERT INTO medical_package (package_id, package_name, description)
VALUES
(1, 'Physiotherapy', 'Physical recovery and injury prevention service.'),
(2, 'Nutrition Plan', 'Personalized sports nutrition support.');

INSERT INTO athlete_package (athlete_id, package_id)
VALUES
(1, 1),
(1, 2);

INSERT INTO athlete_image (image_id, athlete_id, image_url)
VALUES
(1, 1, 'https://example.com/liam_1.jpg'),
(2, 1, 'https://example.com/liam_2.jpg'),
(3, 2, 'https://example.com/mia_1.jpg');

INSERT INTO equipment (equipment_id, athlete_id, equip_name, manufacturer, model, year, mechanical_condition)
VALUES
(1, 1, 'Sport Bike', 'Trek', 'Madone', 2023, 'excellent'),
(2, 2, 'Special Shoes', 'Nike', 'ZoomX', 2024, 'good');

INSERT INTO official (official_id, full_name, email, mobile, specialty_cert)
VALUES
(1, 'Olivia Brown', 'olivia.official@example.com', '0411111111', 'Track and Field Certification'),
(2, 'Daniel Smith', 'daniel.official@example.com', '0422222222', 'Cycling Event Certification');

INSERT INTO trial (trial_id, trial_date, trial_time, performance_data, winner_id)
VALUES
(1, '2026-04-20', '10:30:00', 'Time: 3:45.20; qualified', 1),
(2, '2026-04-21', '14:00:00', 'Score: 89.50; shortlisted', 2);

INSERT INTO athlete_trial (athlete_id, trial_id)
VALUES
(1, 1),
(2, 2);

INSERT INTO trial_official (trial_id, official_id)
VALUES
(1, 1),
(2, 2);

INSERT INTO sponsorship_payment (payment_id, athlete_id, amount, payment_date, sponsor_type)
VALUES
(1, 1, 5000.00, '2026-04-10', 'corporate'),
(2, 2, 3200.00, '2026-04-11', 'government');

INSERT INTO travel_stipend_registration (athlete_id, signing_date, base, bonus, housing_cost)
VALUES
(1, '2026-04-01', 2000.00, 500.00, 300.00),
(2, '2026-04-02', 1800.00, 200.00, 150.00);

SELECT * FROM athlete;
SELECT * FROM athlete_package;
SELECT * FROM trial_official;
SELECT * FROM sponsorship_payment;
SELECT * FROM travel_stipend_registration;


SELECT A.athlete_id, A.first_name, P.amount, T.final_stipend
FROM athlete A, sponsorship_payment P, travel_stipend_registration T
WHERE A.athlete_id = P.athlete_id
  AND A.athlete_id = T.athlete_id
  AND P.amount > 2000
  AND T.final_stipend >= 1500;

SELECT A.first_name, T.trial_id, O.full_name
FROM athlete A, athlete_trial AT, trial_official TOF, official O, trial T
WHERE A.athlete_id = AT.athlete_id
  AND AT.trial_id = T.trial_id
  AND T.trial_id = TOF.trial_id
  AND TOF.official_id = O.official_id;
