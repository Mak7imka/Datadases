USE campus_web;

-- 1. Додавання Сил
INSERT INTO powers (name, type) VALUES 
('bloody fist', 'attack'),
('iron shield', 'defense'),
('Mjolnir strike', 'attack'),
('web shoot', 'defense'),
('repulsor beam', 'attack');

-- 2. Додавання Рас
INSERT INTO races (name) VALUES 
('Human'),
('Kree'),
('Asgardian'),
('Flora colossus');

-- 3. Додавання Команд
INSERT INTO teams (name) VALUES 
('Avengers'),
('Hydra'),
('Guardians of the Galaxy');

-- 4. Оновлення Героїв
UPDATE heroes SET race_id = (SELECT id FROM races WHERE name = 'Human') WHERE name IN ('Iron Man', 'Black Widow', 'Doctor Strange', 'Spider-Man', 'Captain America', 'Hulk');
UPDATE heroes SET race_id = (SELECT id FROM races WHERE name = 'Asgardian') WHERE name = 'Thor';
UPDATE heroes SET race_id = (SELECT id FROM races WHERE name = 'Flora colossus') WHERE name = 'Groot';
UPDATE heroes SET race_id = (SELECT id FROM races WHERE name = 'Kree') WHERE name = 'Mantis'; -- Припустимо для завдання

-- 5. Присвоєння Сил
INSERT INTO heroes_powers (hero_id, power_id, power_points) VALUES 
((SELECT id FROM heroes WHERE name = 'Hulk'), (SELECT id FROM powers WHERE name = 'bloody fist'), 110),
((SELECT id FROM heroes WHERE name = 'Captain America'), (SELECT id FROM powers WHERE name = 'iron shield'), -200),
((SELECT id FROM heroes WHERE name = 'Thor'), (SELECT id FROM powers WHERE name = 'Mjolnir strike'), 150),
((SELECT id FROM heroes WHERE name = 'Iron Man'), (SELECT id FROM powers WHERE name = 'repulsor beam'), 120);

-- 6. Присвоєння Команд
INSERT INTO heroes_teams (hero_id, team_id) VALUES 
((SELECT id FROM heroes WHERE name = 'Iron Man'), (SELECT id FROM teams WHERE name = 'Avengers')),
((SELECT id FROM heroes WHERE name = 'Captain America'), (SELECT id FROM teams WHERE name = 'Avengers')),
((SELECT id FROM heroes WHERE name = 'Thor'), (SELECT id FROM teams WHERE name = 'Avengers')),
((SELECT id FROM heroes WHERE name = 'Black Widow'), (SELECT id FROM teams WHERE name = 'Avengers')),
((SELECT id FROM heroes WHERE name = 'Black Widow'), (SELECT id FROM teams WHERE name = 'Hydra')); -- Упс, шпигун!