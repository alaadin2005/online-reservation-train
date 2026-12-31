CREATE DATABASE IF NOT EXISTS train_reservation;
USE train_reservation;

CREATE TABLE userinfo (
  id INT AUTO_INCREMENT PRIMARY KEY,
  fname VARCHAR(50),
  lname VARCHAR(50),
  email VARCHAR(100),
  gender VARCHAR(10),
  status VARCHAR(30),
  phone VARCHAR(20),
  uname VARCHAR(50) NOT NULL UNIQUE,
  pword VARCHAR(50) NOT NULL
);

CREATE TABLE traininfo (
  train_no VARCHAR(10) NOT NULL,
  train_name VARCHAR(100),
  source VARCHAR(50),
  destination VARCHAR(50),
  doj VARCHAR(20) NOT NULL,
  class VARCHAR(10) NOT NULL,
  departure VARCHAR(10),
  arrival VARCHAR(10),
  distance VARCHAR(10),
  travel_time VARCHAR(10),
  no_of_seat_available INT,
  PRIMARY KEY (train_no, doj, class)
);

CREATE TABLE bookinfo (
  id INT AUTO_INCREMENT PRIMARY KEY,
  train_no VARCHAR(10),
  train_name VARCHAR(100),
  source VARCHAR(50),
  destination VARCHAR(50),
  date VARCHAR(20),
  class VARCHAR(10),
  name VARCHAR(100),
  age VARCHAR(5),
  gender VARCHAR(10),
  berth VARCHAR(20),
  senior VARCHAR(20),
  aadhaar VARCHAR(20)
);

INSERT INTO userinfo (fname, lname, uname, pword) VALUES ('Test', 'User', 'test', '1234');

INSERT INTO traininfo VALUES
('1001','Cairo Express','Cairo','Alexandria','2027-01-15','AC','08:00','10:30','220km','2h30m',50),
('1001','Cairo Express','Cairo','Alexandria','2027-01-15','SL','08:00','10:30','220km','2h30m',100),
('2002','Delta Line','Alexandria','Cairo','2027-01-15','AC','17:00','19:30','220km','2h30m',50);
