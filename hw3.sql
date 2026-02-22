-- 1
CREATE TABLE Booking (
    agent VARCHAR(25),
    traveler_ssn INTEGER,
    trip_id INTEGER,
    PRIMARY KEY(agent, traveler_ssn, trip_id)
);

-- 2
CREATE TABLE TravelAgent (
    name VARCHAR(25),
    years_experience INTEGER,
    phone VARCHAR(12),
    PRIMARY KEY(name)
);

-- 3
CREATE TABLE Traveler (
    name VARCHAR(25),
    ssn INTEGER UNIQUE,
    dob DATE,
    PRIMARY KEY(ssn)
);

-- 4
CREATE TABLE Trip (
    id INTEGER,
    start_location VARCHAR(50),
    end_location VARCHAR(50),
    start_date DATE,
    end_date DATE,
    PRIMARY KEY(id)
);

-- 5
INSERT INTO TravelAgent (name, years_experience, phone) 
    VALUES
    ('Alice Brown', 12, '123-456-7890'),
    ('John Smith', 8, '234-567-8901'),
    ('Michael Johnson', 5, '345-678-9012'),
    ('Sarah Williams', 15, '456-789-0123'),
    ('Daniel Lee', 20, '567-890-1234'),
    ('Rachel Green', 3, '678-901-2345');

-- 6
INSERT INTO Traveler (name, ssn, dob) 
    VALUES
    ('David Harris', 101, '1985-06-12'),
    ('Sarah Connor', 102, '1992-03-05'),
    ('Mike Johnson', 103, '1998-09-17'),
    ('Laura White', 104, '1995-04-23'),
    ('James Miller', 105, '2000-08-14'),
    ('Emma Watson', 106, '1997-11-30'),
    ('Chris Evans', 107, '1993-06-21'),
    ('Sophia Brown', 108, '1999-02-25');

-- 7
INSERT INTO Booking (agent, traveler_ssn, trip_id) 
    VALUES
    ('Alice Brown', 101, 201),
    ('John Smith', 102, 202),
    ('Michael Johnson', 103, 203),
    ('Sarah Williams', 104, 204),
    ('Daniel Lee', 105, 205),
    ('Alice Brown', 106, 206),
    ('Rachel Green', 107, 207),
    ('John Smith', 108, 201),
    ('Alice Brown', 101, 208);

-- 8
INSERT INTO Trip (id, start_location, end_location, start_date, end_date) 
    VALUES
    (201, 'New York', 'Paris', '2025-07-10', '2025-07-20'),
    (202, 'Tokyo', 'Sydney', '2025-08-01', '2025-08-15'),
    (203, 'London', 'Rome', '2025-09-05', '2025-09-15'),
    (204, 'Miami', 'New York', '2025-06-15', '2025-06-20'),
    (205, 'San Francisco', 'Berlin', '2025-10-01', '2025-10-10'),
    (206, 'Chicago', 'Los Angeles', '2025-09-10', '2025-09-12'),
    (207, 'Boston', 'Dubai', '2025-07-05', '2025-07-18'),
    (208, 'New York', 'Dubai', '2025-09-10', '2025-09-15');

-- 9
SELECT name, phone, 'Experienced Agent' AS Experience
FROM TravelAgent
WHERE years_experience > 10;

-- 10
SELECT start_date, end_date
FROM Trip
WHERE start_location = 'New York';

-- 11
SELECT *
FROM Trip
WHERE start_location = 'New York' AND end_location = 'Paris';

-- 12
SELECT *
FROM Trip
WHERE start_location = 'New York' OR start_location = 'Miami';

--13
SELECT *
FROM Trip
WHERE start_date > '2025-08-01';

--14
SELECT traveler_ssn, trip_id
FROM Booking
WHERE agent = 'Alice Brown';

--15
SELECT *
FROM Traveler
WHERE name LIKE '_a%';

--16
SELECT *
FROM Traveler
WHERE name NOT LIKE 'David Harris';

--17
SELECT *
FROM TravelAgent
WHERE phone LIKE '456%';

--18
SELECT *
FROM Trip
WHERE start_date BETWEEN '2025-07-01' AND '2025-09-30';