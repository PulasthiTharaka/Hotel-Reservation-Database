-- Example queries. Run after schema.sql and sample_data.sql.
USE hotel_reservation_db_management_system;

-- Reservations with the guest and the administrator who approved them
SELECT r.reservation_id, CONCAT(g.first_name, ' ', g.last_name) AS guest,
       r.check_in_time, r.status, a.name AS approved_by
FROM Reservation r
JOIN Guest g ON g.guest_id = r.guest_id
JOIN Reservation_System_Administrator a ON a.admin_id = r.admin_id
ORDER BY r.check_in_time;

-- Cost of extra services for each reservation
SELECT rs.reservation_id, SUM(rs.num_of_services * s.price) AS service_cost
FROM Reservation_Service rs
JOIN Service s ON s.service_id = rs.service_id
GROUP BY rs.reservation_id;

-- Everything booked under each reservation
SELECT reservation_id, 'Room' AS booking, room_id AS number, room_type AS details FROM Room
UNION ALL
SELECT reservation_id, 'Hall', hall_id, CONCAT(hall_size, ' seats') FROM Hall
UNION ALL
SELECT reservation_id, 'Dining', table_id, dining_type FROM Dining
ORDER BY reservation_id, booking;
