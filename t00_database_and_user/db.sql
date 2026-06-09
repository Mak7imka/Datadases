CREATE DATABASE campus_web;
CREATE USER 'maksim'@'localhost' IDENTIFIED BY 'securepass';
GRANT ALL PRIVILEGES ON campus_web.* TO 'maksim'@'localhost';
