USE campus_web;

-- 1. Select the most powerful hero (sum of all skills)
SELECT heroes.name, SUM(heroes_powers.power_points) AS total_power
FROM heroes
JOIN heroes_powers ON heroes.id = heroes_powers.hero_id
GROUP BY heroes.id
ORDER BY total_power DESC, heroes.id ASC
LIMIT 1;

-- 2. Select the weakest hero
SELECT heroes.name, SUM(heroes_powers.power_points) AS defense_power
FROM heroes
JOIN heroes_powers ON heroes.id = heroes_powers.hero_id
JOIN powers ON heroes_powers.power_id = powers.id
WHERE powers.type = 'defense'
GROUP BY heroes.id
ORDER BY defense_power ASC
LIMIT 1;

-- 3. Select loyal Avengers sorted by power
SELECT heroes.name, SUM(heroes_powers.power_points) AS total_power
FROM heroes
JOIN heroes_teams ON heroes.id = heroes_teams.hero_id
JOIN teams ON heroes_teams.team_id = teams.id
JOIN heroes_powers ON heroes.id = heroes_powers.hero_id
WHERE teams.name = 'Avengers'
AND heroes.id NOT IN (
    SELECT hero_id 
    FROM heroes_teams 
    GROUP BY hero_id 
    HAVING COUNT(team_id) > 1
)
GROUP BY heroes.id
ORDER BY total_power DESC;

-- 4. Total power of Avengers vs Hydra (Weakest first)
SELECT teams.name, SUM(heroes_powers.power_points) AS total_team_power
FROM teams
JOIN heroes_teams ON teams.id = heroes_teams.team_id
JOIN heroes ON heroes_teams.hero_id = heroes.id
JOIN heroes_powers ON heroes.id = heroes_powers.hero_id
WHERE teams.name IN ('Avengers', 'Hydra')
GROUP BY teams.name
ORDER BY total_team_power ASC;