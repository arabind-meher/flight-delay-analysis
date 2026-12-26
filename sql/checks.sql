SELECT
    flightdate,
    reporting_airline,
    flight_number_reporting_airline,
    origin,
    dest,
    COUNT(*) AS row_count
FROM raw.flights
GROUP BY flightdate, reporting_airline, flight_number_reporting_airline, origin, dest
HAVING COUNT(*) > 1;
