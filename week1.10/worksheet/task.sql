-- W1

SELECT mt.membership, COUNT(*) AS trip_count, ROUND(SUM(t.cost), 2) AS total_cost
FROM members mt
JOIN trips t ON mt.member_id = t.member_id
GROUP BY mt.membership
ORDER BY trip_count DESC;

-- W2

-- W3

-- W4

-- W5