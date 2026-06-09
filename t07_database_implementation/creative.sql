-- 1. Створення бази даних
CREATE DATABASE IF NOT EXISTS avengers_log;
USE avengers_log;

-- 2. Створення таблиць

-- Таблиця: BASES (Бази)
CREATE TABLE IF NOT EXISTS bases (
    id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(255) NOT NULL,
    type ENUM('HQ', 'Outpost', 'Secret') NOT NULL DEFAULT 'Outpost',
    PRIMARY KEY (id)
);

-- Таблиця: AVENGERS (Герої)
-- Має зовнішній ключ до bases
CREATE TABLE IF NOT EXISTS avengers (
    id INT NOT NULL AUTO_INCREMENT,
    codename VARCHAR(50) NOT NULL UNIQUE,
    real_name VARCHAR(100) DEFAULT NULL,
    base_id INT NOT NULL,
    status ENUM('Active', 'Retired', 'MIA') NOT NULL DEFAULT 'Active',
    PRIMARY KEY (id),
    FOREIGN KEY (base_id) REFERENCES bases(id) ON DELETE RESTRICT,
    INDEX idx_base (base_id)
);

-- Таблиця: MISSIONS (Місії)
CREATE TABLE IF NOT EXISTS missions (
    id INT NOT NULL AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(255) NOT NULL,
    objective TEXT NOT NULL,
    priority ENUM('Low', 'Medium', 'High', 'Omega') NOT NULL,
    start_date DATE NOT NULL,
    PRIMARY KEY (id),
    INDEX idx_date (start_date)
);

-- Таблиця: MISSION_LOGS (Журнал місій - зв'язок Many-to-Many)
-- Зв'язує Avengers та Missions
CREATE TABLE IF NOT EXISTS mission_logs (
    id INT NOT NULL AUTO_INCREMENT,
    mission_id INT NOT NULL,
    avenger_id INT NOT NULL,
    role ENUM('Leader', 'Support', 'Recon', 'Heavy') NOT NULL,
    outcome TEXT DEFAULT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (mission_id) REFERENCES missions(id) ON DELETE CASCADE,
    FOREIGN KEY (avenger_id) REFERENCES avengers(id) ON DELETE CASCADE
);

-- 3. Наповнення даними (мінімум 10 записів на таблицю)

-- Insert BASES
INSERT INTO bases (name, location, type) VALUES
('Avengers Tower', 'New York, USA', 'HQ'),
('Avengers Compound', 'Upstate New York, USA', 'HQ'),
('Sanctum Sanctorum', 'New York, USA', 'Outpost'),
('Wakanda Royal Palace', 'Wakanda', 'Secret'),
('S.H.I.E.L.D. Helicarrier', 'Mobile (Air)', 'HQ'),
('Barton Farm', 'Missouri, USA', 'Secret'),
('Kamar-Taj', 'Kathmandu, Nepal', 'Secret'),
('Pym Technologies', 'San Francisco, USA', 'Outpost'),
('Triskelion', 'Washington D.C., USA', 'HQ'),
('Knowhere', 'Space', 'Outpost');

-- Insert AVENGERS
-- Використовуємо ID баз, які ми щойно створили (1-10)
INSERT INTO avengers (codename, real_name, base_id, status) VALUES
('Iron Man', 'Tony Stark', 1, 'MIA'),
('Captain America', 'Steve Rogers', 2, 'Retired'),
('Thor', 'Thor Odinson', 2, 'Active'),
('Black Widow', 'Natasha Romanoff', 5, 'MIA'),
('Hulk', 'Bruce Banner', 1, 'Active'),
('Hawkeye', 'Clint Barton', 6, 'Retired'),
('Doctor Strange', 'Stephen Strange', 3, 'Active'),
('Black Panther', 'T-Challa', 4, 'Active'),
('Spider-Man', 'Peter Parker', 1, 'Active'),
('Ant-Man', 'Scott Lang', 8, 'Active'),
('Scarlet Witch', 'Wanda Maximoff', 2, 'Active');

-- Insert MISSIONS
INSERT INTO missions (title, location, objective, priority, start_date) VALUES
('Battle of New York', 'New York, USA', 'Stop Loki and the Chitauri invasion.', 'Omega', '2012-05-04'),
('Fall of SHIELD', 'Washington D.C., USA', 'Expose Hydra within SHIELD.', 'High', '2014-04-01'),
('Battle of Sokovia', 'Sokovia', 'Stop Ultron from lifting the city.', 'Omega', '2015-05-06'),
('Lagos Operation', 'Lagos, Nigeria', 'Capture Crossbones.', 'Medium', '2016-05-03'),
('Civil War Airport Battle', 'Leipzig, Germany', 'Apprehend Captain America.', 'High', '2016-06-12'),
('Defense of Sanctum', 'New York, USA', 'Protect the Time Stone from Ebony Maw.', 'High', '2018-04-27'),
('Battle of Wakanda', 'Wakanda', 'Prevent Thanos from getting the Mind Stone.', 'Omega', '2018-04-30'),
('Time Heist', 'Various Timelines', 'Retrieve Infinity Stones to undo the Snap.', 'Omega', '2023-10-15'),
('Battle of Earth', 'Upstate New York, USA', 'Defeat Thanos army once and for all.', 'Omega', '2023-10-17'),
('London Elemental Attack', 'London, UK', 'Stop the Elemental monsters.', 'Medium', '2024-07-02');

-- Insert MISSION_LOGS
-- Зв'язуємо місії (id 1-10) з героями (id 1-11)
INSERT INTO mission_logs (mission_id, avenger_id, role, outcome) VALUES
(1, 1, 'Leader', 'Intercepted nuke, survived fall.'),
(1, 5, 'Heavy', 'Smashed Chitauri forces.'),
(2, 2, 'Leader', 'Disabled Helicarriers, fell into Potomac.'),
(2, 4, 'Support', 'Leaked Hydra files to internet.'),
(3, 1, 'Leader', 'Created Ultron, then helped destroy him.'),
(3, 11, 'Support', 'Defended the core, lost brother.'),
(5, 9, 'Recon', 'Captured Captain America shield temporarily.'),
(5, 10, 'Heavy', 'Became Giant-Man, distracted Iron Man team.'),
(7, 8, 'Leader', 'Led Wakandan army defense.'),
(7, 3, 'Heavy', 'Arrived with Stormbreaker, failed to aim for head.'),
(9, 1, 'Leader', 'Snapped fingers, sacrificed self for victory.'),
(9, 2, 'Leader', 'Wielded Mjolnir, assembled Avengers.');
