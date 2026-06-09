USE campus_web;

-- 1. Powers 
CREATE TABLE IF NOT EXISTS powers (
    id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL UNIQUE,
    type ENUM('attack', 'defense') NOT NULL,
    PRIMARY KEY (id)
);

-- 2. Heroes <-> Powers
CREATE TABLE IF NOT EXISTS heroes_powers (
    hero_id INT NOT NULL,
    power_id INT NOT NULL,
    power_points INT NOT NULL,
    FOREIGN KEY (hero_id) REFERENCES heroes(id) ON DELETE CASCADE,
    FOREIGN KEY (power_id) REFERENCES powers(id) ON DELETE CASCADE,
    PRIMARY KEY (hero_id, power_id)
);

-- 3. Races
CREATE TABLE IF NOT EXISTS races (
    id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(30) NOT NULL UNIQUE,
    PRIMARY KEY (id)
);

-- 4. Heroes
ALTER TABLE heroes ADD COLUMN race_id INT;
ALTER TABLE heroes ADD CONSTRAINT fk_heroes_races FOREIGN KEY (race_id) REFERENCES races(id) ON DELETE SET NULL;

-- 5. Teams
CREATE TABLE IF NOT EXISTS teams (
    id INT NOT NULL AUTO_INCREMENT,
    name VARCHAR(30) NOT NULL UNIQUE,
    PRIMARY KEY (id)
);

-- Heroes <-> Teams
CREATE TABLE IF NOT EXISTS heroes_teams (
    hero_id INT NOT NULL,
    team_id INT NOT NULL,
    FOREIGN KEY (hero_id) REFERENCES heroes(id) ON DELETE CASCADE,
    FOREIGN KEY (team_id) REFERENCES teams(id) ON DELETE CASCADE,
    PRIMARY KEY (hero_id, team_id)
);
