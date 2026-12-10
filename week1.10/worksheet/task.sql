-- W1

SELECT mt.membership, COUNT(*) AS trip_count, ROUND(SUM(t.cost), 2) AS total_cost
FROM members mt
JOIN trips t ON mt.member_id = t.member_id
GROUP BY mt.membership
ORDER BY trip_count DESC;

-- W2

SELECT m.first_name, m.last_name, COUNT(*) as trip_count
FROM members m
JOIN trips t ON m.member_id = t.member_id
GROUP BY m.member_id
HAVING COUNT(*) > 10
ORDER BY trip_count DESC, last_name;

-- W3

SELECT t.trip_id, m.last_name, t.start_station, t.duration_mins
FROM trips t
JOIN members m ON t.member_id = m.member_id
WHERE t.duration_mins > 60
ORDER BY t.duration_mins DESC;

-- W4

SELECT s.name, COUNT(*) as trip_count
FROM stations s
JOIN trips t ON s.station_id = t.start_station, t.end_station
WHERE t.start_time LIKE '%2026-11'
HAVING COUNT(*) > 5
ORDER BY trip_count DESC, s.name;


-- W5