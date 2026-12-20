-- Reconstructed from the exported columns and values for November 17.
SELECT service_id, date, TO_CHAR(date, 'FMDay') AS day_of_week, exception_type,
       CASE exception_type WHEN 1 THEN 'Service Added'
                           WHEN 2 THEN 'Service Removed' END AS exception_description,
       CASE WHEN date = DATE '2026-11-17' THEN 'Dataset Date'
            ELSE 'Other Date' END AS dataset_date_status
FROM static_calendar_dates
ORDER BY date, exception_type;
