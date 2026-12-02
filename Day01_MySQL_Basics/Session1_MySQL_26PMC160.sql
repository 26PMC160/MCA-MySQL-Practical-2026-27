CREATE DATABASE library_db;
USE library_db;
CREATE TABLE book
(
    book_id           INT           AUTO_INCREMENT PRIMARY KEY,
    title             VARCHAR(120)  NOT NULL,
    isbn              VARCHAR(20)   UNIQUE,
    price             DECIMAL(10,2) NOT NULL,
    publication_year  INT           NOT NULL,

    CONSTRAINT chk_price CHECK (price > 0),
    CONSTRAINT chk_year  CHECK (publication_year >= 1900)
);
CREATE TABLE member
(
    member_id        INT           AUTO_INCREMENT PRIMARY KEY,
    member_name      VARCHAR(50)  NOT NULL,
    email            VARCHAR(80)  UNIQUE,
    membership_type  VARCHAR(20)   DEFAULT 'Regular',
    age              INT           NOT NULL,

    CONSTRAINT chk_age CHECK (age >= 18)
);

SHOW TABLES;

DESCRIBE book;

DESCRIBE member;