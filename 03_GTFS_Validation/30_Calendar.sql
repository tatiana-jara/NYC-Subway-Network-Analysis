-- Reconstructed from the exported columns and values. The date range is inclusive.
SELECT service_id, monday, tuesday, wednesday, thursday, friday, saturday, sunday,
       monday + tuesday + wednesday + thursday + friday + saturday + sunday AS active_days_per_week,
       start_date, end_date,
       end_date - start_date + 1 AS validity_period_days,
       CASE WHEN start_date <= end_date THEN 'Valid' ELSE 'Invalid' END AS date_range_status
FROM static_calendar
ORDER BY active_days_per_week DESC, service_id;
