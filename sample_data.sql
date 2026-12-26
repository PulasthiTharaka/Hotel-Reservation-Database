-- Made-up data for trying the database. Run after schema.sql.
USE hotel_reservation_db_management_system;

INSERT INTO Guest VALUES
  ('G001', 'Sample', 'A', 'Guest', '000000001V', 'guest1@example.com', 'F', 'Sri Lanka', 'Western', 'Colombo', 'First Street', '1', 'ACTIVE'),
  ('G002', 'Demo', 'B', 'Visitor', '000000002V', 'guest2@example.com', 'M', 'Sri Lanka', 'Central', 'Kandy', 'Second Street', '2', 'ACTIVE');

INSERT INTO Guest_Phone_Numbers VALUES ('G001', '0000000001', 'ACTIVE'), ('G002', '0000000002', 'ACTIVE');

INSERT INTO Reservation_System_Administrator VALUES ('A001', 'Front Office Manager', 'F', 'Example Admin', 'ACTIVE');
INSERT INTO Administrator_Phone_Numbers VALUES ('A001', '0000000003', 'ACTIVE');

INSERT INTO Reservation
  (reservation_id, check_in_time, check_out_time, guest_id, reserved_time, canceled_time, approved_time, admin_id, refunded, status) VALUES
  ('R001', '2024-03-01 14:00:00', '2024-03-03 11:00:00', 'G001', '2024-02-10 09:00:00', NULL, '2024-02-11 10:00:00', 'A001', 0, 'APPROVED'),
  ('R002', '2024-03-05 18:00:00', '2024-03-05 23:00:00', 'G002', '2024-02-12 12:00:00', '2024-02-20 08:00:00', '2024-02-13 09:00:00', 'A001', 5000, 'CANCELED');

INSERT INTO Room VALUES (101, 'R001', 'Double', 'BOOKED');
INSERT INTO Dining VALUES (5, 'R001', 'Dinner', 'BOOKED');
INSERT INTO Hall VALUES (1, 'R002', 150, 'CANCELED');

INSERT INTO Service VALUES ('S001', 'Airport pickup', 4500, 'ACTIVE'), ('S002', 'Laundry', 1000, 'ACTIVE');
INSERT INTO Reservation_Service VALUES ('R001', 'S001', 1, 'ACTIVE'), ('R001', 'S002', 2, 'ACTIVE');

INSERT INTO Payment VALUES ('P001', 'Card', 46500, '2024-03-03 11:05:00', 1500, 'G001', 'PAID');
