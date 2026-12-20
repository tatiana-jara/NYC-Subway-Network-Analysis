SELECT EXTRACT(HOUR
               FROM TO_TIMESTAMP(start_time) AT TIME ZONE 'America/New_York') AS hour_of_day,
       COUNT(*) AS total_trips
FROM trips
WHERE (TO_TIMESTAMP(start_time) AT TIME ZONE 'America/New_York')::DATE = DATE '2026-11-17'
GROUP BY hour_of_day
ORDER BY hour_of_day;
