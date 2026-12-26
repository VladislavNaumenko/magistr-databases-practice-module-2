SET TIME ZONE 'UTC';

SELECT
    r.route_no,
    dep.airport_name->>'ru' AS departure_airport_name,
    dep.airport_name->>'en' AS departure_airport_name_en,
    arr.airport_name->>'ru' AS arrival_airport_name,
    f.actual_arrival AS actual_arrival
FROM bookings.routes AS r
JOIN bookings.airports_data AS dep
    ON dep.airport_code = r.departure_airport
JOIN bookings.airports_data AS arr
    ON arr.airport_code = r.arrival_airport
JOIN bookings.flights AS f
    ON f.route_no = r.route_no
WHERE f.status = 'Arrived'
ORDER BY f.actual_arrival DESC
LIMIT 20;
