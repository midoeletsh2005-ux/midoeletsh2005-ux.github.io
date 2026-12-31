-- Great Britain | SQL Server | full five-year extract
-- Check the grain before joining. Joining both detail tables directly multiplies rows.
SELECT collision_year, COUNT(*) AS collisions,
       COUNT(DISTINCT collision_index) AS unique_keys,
       SUM(CASE WHEN longitude IS NULL AND latitude IS NULL THEN 1 ELSE 0 END) AS no_coordinates
FROM dbo.Collisions
GROUP BY collision_year ORDER BY collision_year;

-- Original referential integrity checks.
SELECT COUNT(*) AS UnmatchedCasualties
FROM dbo.Casualty AS ca
LEFT JOIN dbo.Collisions AS co
    ON ca.collision_index = co.collision_index
WHERE co.collision_index IS NULL;


SELECT COUNT(*) AS UnmatchedVehicles
FROM dbo.Vehicle AS v
LEFT JOIN dbo.Collisions AS c
    ON v.collision_index = c.collision_index
WHERE c.collision_index IS NULL;

-- Check reported vs observed vehicle counts without dropping collisions with zero matches.
WITH counts AS (
    SELECT collision_index, COUNT(*) AS observed
    FROM dbo.Vehicle GROUP BY collision_index
)
SELECT c.collision_year, COUNT(*) AS discrepancies
FROM dbo.Collisions AS c
LEFT JOIN counts AS v ON v.collision_index = c.collision_index
WHERE c.number_of_vehicles <> COALESCE(v.observed,0)
GROUP BY c.collision_year ORDER BY c.collision_year;
