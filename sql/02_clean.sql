DROP TABLE IF EXISTS clean.flights;

CREATE TABLE clean.flights AS
SELECT
    flightdate::DATE AS flight_date,
    reporting_airline::TEXT AS airline,
    flight_number_reporting_airline::TEXT AS flight_number,
    NULLIF(tail_number, '')::TEXT AS tail_number,
    origin::TEXT AS origin,
    dest::TEXT AS dest,
    REPLACE(NULLIF(crsdeptime, ''), '2400', '0000')::TIME AS sched_dep_time,
    REPLACE(NULLIF(deptime, ''), '2400', '0000')::TIME AS dep_time,
    REPLACE(NULLIF(crsarrtime, ''), '2400', '0000')::TIME AS sched_arr_time,
    REPLACE(NULLIF(arrtime, ''), '2400', '0000')::TIME AS arr_time,
    NULLIF(crselapsedtime, '')::NUMERIC::INTEGER AS sched_duration,
    NULLIF(depdelay, '')::NUMERIC::INTEGER AS dep_delay,
    NULLIF(arrdelay, '')::NUMERIC::INTEGER AS arr_delay,
    cancelled::NUMERIC::INTEGER::BOOLEAN AS cancelled,
    NULLIF(cancellationcode, '')::TEXT AS cancellation_code,
    diverted::NUMERIC::INTEGER::BOOLEAN AS diverted,
    NULLIF(carrierdelay, '')::NUMERIC::INTEGER AS carrier_delay,
    NULLIF(weatherdelay, '')::NUMERIC::INTEGER AS weather_delay,
    NULLIF(nasdelay, '')::NUMERIC::INTEGER AS nas_delay,
    NULLIF(securitydelay, '')::NUMERIC::INTEGER AS security_delay,
    NULLIF(lateaircraftdelay, '')::NUMERIC::INTEGER AS late_aircraft_delay
FROM raw.flights;

ALTER TABLE clean.flights
ADD PRIMARY KEY (flight_date, airline, flight_number, origin, dest);
