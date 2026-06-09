USE avengers_log;

/* ANALYTICAL QUERY: "High-Stakes Hero Leaderboard"
   
   Цей запит визначає найактивніших героїв у складних місіях ('High' або 'Omega').
   Використовує:
   - CTE для підготовки агрегованих даних.
   - Віконну функцію DENSE_RANK() для побудови рейтингу.
   - GROUP_CONCAT для створення списку місій в одній комірці.
*/

WITH HeroPerformance AS (
    SELECT 
        a.codename AS hero_name,
        b.name AS base_location,
        COUNT(ml.mission_id) AS mission_count,
        /* Збираємо назви місій в один рядок, розділяючи крапкою з комою */
        GROUP_CONCAT(m.title ORDER BY m.start_date SEPARATOR '; ') AS mission_history
    FROM avengers a
    JOIN bases b ON a.base_id = b.id
    JOIN mission_logs ml ON a.id = ml.avenger_id  -- Виправлено: a.id замість a.avenger_id
    JOIN missions m ON ml.mission_id = m.id
    WHERE m.priority IN ('High', 'Omega')
    GROUP BY a.id, a.codename, b.name
    HAVING mission_count >= 1
)
SELECT 
    DENSE_RANK() OVER (ORDER BY mission_count DESC) AS `Rank`,
    hero_name AS `Avenger`,
    base_location AS `Base`,
    mission_count AS `High_Priority_Missions`,
    mission_history AS `Mission_List`
FROM HeroPerformance;