-- 1. Runner table
CREATE TABLE runner (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    main_distance INT NOT NULL,          -- in meters
    age INT CHECK (age > 0),
    is_female BIT NOT NULL               -- 1 = female, 0 = male
);

-- 2. Event table
CREATE TABLE event (
    id INT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    city VARCHAR(100) NOT NULL
);

-- 3. Runner_Event table (many-to-many relationship)
CREATE TABLE runner_event (
    runner_id INT,
    event_id INT,
    PRIMARY KEY (runner_id, event_id),
    FOREIGN KEY (runner_id) REFERENCES runner(id),
    FOREIGN KEY (event_id) REFERENCES event(id)
);



SELECT 
    main_distance,
    COUNT(*) AS runners_number
FROM runner
GROUP BY main_distance
HAVING COUNT(*) > 3;


SELECT 
    main_distance,
    COUNT(*) AS runners_number
FROM runner
GROUP BY main_distance;


INSERT INTO runner (id, name, main_distance, age, is_female) VALUES
(101, 'Hassan', 5000, 27, 0),
(102, 'Maria', 5000, 24, 1),
(103, 'John', 5000, 30, 0),
(104, 'Aisha', 5000, 22, 1);


SELECT 
    main_distance,
    COUNT(*) AS runners_number
FROM runner
GROUP BY main_distance
HAVING COUNT(*) > 3;


SELECT 
    main_distance,
    COUNT(*) AS runners_number
FROM runner
GROUP BY main_distance
HAVING COUNT(*) > 3;


SELECT 
    e.name AS event_name,
    COUNT(re.runner_id) AS runner_count
FROM event e
LEFT JOIN runner_event re 
    ON e.id = re.event_id
GROUP BY e.name;


SELECT * FROM event;
SELECT * FROM runner_event;

INSERT INTO runner_event (runner_id, event_id) VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 2),
(5, 3);




SELECT * FROM event;



SELECT 
    e.name AS event_name,
    COUNT(re.runner_id) AS runner_count
FROM event e
LEFT JOIN runner_event re 
    ON e.id = re.event_id
GROUP BY e.name;


SELECT 
    r.main_distance,
    COUNT(CASE WHEN r.age < 20 THEN 1 END) AS under_20,
    COUNT(CASE WHEN r.age BETWEEN 20 AND 29 THEN 1 END) AS age_20_29,
    COUNT(CASE WHEN r.age BETWEEN 30 AND 39 THEN 1 END) AS age_30_39,
    COUNT(CASE WHEN r.age BETWEEN 40 AND 49 THEN 1 END) AS age_40_49,
    COUNT(CASE WHEN r.age >= 50 THEN 1 END) AS over_50
FROM runner r
GROUP BY r.main_distance;
