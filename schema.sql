-- Hotel Reservation Database Management System (MySQL / MariaDB)

CREATE DATABASE IF NOT EXISTS hotel_reservation_db_management_system;
USE hotel_reservation_db_management_system;

CREATE TABLE Guest (
    guest_id varchar(255) NOT NULL PRIMARY KEY,
    first_name varchar(255) NOT NULL,
    middle_name varchar(255) NOT NULL,
    last_name varchar(255) NOT NULL,
    nic varchar(15) NOT NULL,
    email varchar(255) NOT NULL,
    gender char(1) NOT NULL,
    country varchar(50) NOT NULL,
    province varchar(50) NOT NULL,
    city varchar(50) NOT NULL,
    street varchar(50) NOT NULL,
    house_no varchar(50) NOT NULL,
    status varchar(10) NOT NULL
);

CREATE TABLE Guest_Phone_Numbers (
    guest_id varchar(255) NOT NULL,
    guest_phone_number varchar(20) NOT NULL,
    status varchar(10) NOT NULL,
    PRIMARY KEY (guest_id, guest_phone_number),
    FOREIGN KEY (guest_id) REFERENCES Guest(guest_id)
);

CREATE TABLE Reservation_System_Administrator (
    admin_id varchar(50) NOT NULL PRIMARY KEY,
    position varchar(255) NOT NULL,
    gender char(1) NOT NULL,
    name varchar(255) NOT NULL,
    status varchar(10) NOT NULL
);

CREATE TABLE Administrator_Phone_Numbers (
    admin_id varchar(50) NOT NULL,
    admin_phone_number varchar(20) NOT NULL,
    status varchar(10) NOT NULL,
    PRIMARY KEY (admin_id, admin_phone_number),
    FOREIGN KEY (admin_id) REFERENCES Reservation_System_Administrator(admin_id)
);

-- One administrator approves each reservation; an administrator can approve many.
CREATE TABLE Reservation (
    reservation_id varchar(255) NOT NULL PRIMARY KEY,
    check_in_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    check_out_time timestamp NULL,
    guest_id varchar(255) NOT NULL,
    reserved_time timestamp NULL,
    canceled_time timestamp NULL,
    updated_time timestamp NULL,
    approved_time timestamp NULL,
    admin_id varchar(50) NOT NULL,
    refunded double NOT NULL,
    status varchar(10) NOT NULL,
    FOREIGN KEY (guest_id) REFERENCES Guest(guest_id),
    FOREIGN KEY (admin_id) REFERENCES Reservation_System_Administrator(admin_id)
);

CREATE TABLE Payment (
    payment_id varchar(255) NOT NULL PRIMARY KEY,
    payment_type varchar(255) NOT NULL,
    total_cost double NOT NULL,
    payment_date timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    discount double NOT NULL,
    guest_id varchar(255) NOT NULL,
    status varchar(10) NOT NULL,
    FOREIGN KEY (guest_id) REFERENCES Guest(guest_id)
);

CREATE TABLE Service (
    service_id varchar(255) NOT NULL PRIMARY KEY,
    service_name varchar(255) NOT NULL,
    price double NOT NULL,
    status varchar(10) NOT NULL
);

CREATE TABLE Reservation_Service (
    reservation_id varchar(255) NOT NULL,
    service_id varchar(255) NOT NULL,
    num_of_services int NOT NULL,
    status varchar(10) NOT NULL,
    PRIMARY KEY (reservation_id, service_id),
    FOREIGN KEY (reservation_id) REFERENCES Reservation(reservation_id),
    FOREIGN KEY (service_id) REFERENCES Service(service_id)
);

-- A reservation can include any mix of rooms, halls and dining tables.
CREATE TABLE Room (
    room_id int NOT NULL,
    reservation_id varchar(255) NOT NULL,
    room_type varchar(255) NOT NULL,
    status varchar(10) NOT NULL,
    PRIMARY KEY (room_id, reservation_id),
    FOREIGN KEY (reservation_id) REFERENCES Reservation(reservation_id)
);

CREATE TABLE Hall (
    hall_id int NOT NULL,
    reservation_id varchar(255) NOT NULL,
    hall_size int NOT NULL,
    status varchar(10) NOT NULL,
    PRIMARY KEY (hall_id, reservation_id),
    FOREIGN KEY (reservation_id) REFERENCES Reservation(reservation_id)
);

CREATE TABLE Dining (
    table_id int NOT NULL,
    reservation_id varchar(255) NOT NULL,
    dining_type varchar(255) NOT NULL,
    status varchar(10) NOT NULL,
    PRIMARY KEY (table_id, reservation_id),
    FOREIGN KEY (reservation_id) REFERENCES Reservation(reservation_id)
);
