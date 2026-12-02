-- CampusWorkshop Hub - database script (MySQL 8)
-- Each microservice owns its own database.
-- Note: the services also create/update these tables automatically (spring.jpa.hibernate.ddl-auto=update),
-- so running this script is optional. It is included as a deliverable and for a manual setup.
-- Sample workshops are in seed.sql. The default admin (admin@campus.com / admin123) is created by the
-- Auth Service on first start, because the password must be stored as a BCrypt hash.

-- ---------------------------------------------------------------
-- 1. Auth Service
-- ---------------------------------------------------------------
CREATE DATABASE IF NOT EXISTS skillconnect_auth;
USE skillconnect_auth;

CREATE TABLE IF NOT EXISTS users (
    id       BIGINT       NOT NULL AUTO_INCREMENT,
    name     VARCHAR(255) NOT NULL,
    email    VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role     VARCHAR(20)  NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uk_users_email (email)
);

-- ---------------------------------------------------------------
-- 2. Workshop Service
-- ---------------------------------------------------------------
CREATE DATABASE IF NOT EXISTS skillconnect_workshop;
USE skillconnect_workshop;

CREATE TABLE IF NOT EXISTS workshops (
    id          BIGINT         NOT NULL AUTO_INCREMENT,
    title       VARCHAR(255)   NOT NULL,
    category    VARCHAR(255)   NOT NULL,
    description VARCHAR(2000),
    duration    VARCHAR(255)   NOT NULL,
    trainer     VARCHAR(255)   NOT NULL,
    fee         DECIMAL(10, 2) NOT NULL,
    seats       INT            NOT NULL,
    PRIMARY KEY (id)
);


-- ---------------------------------------------------------------
-- 3. Registration Service
-- ---------------------------------------------------------------
CREATE DATABASE IF NOT EXISTS skillconnect_registration;
USE skillconnect_registration;

CREATE TABLE IF NOT EXISTS registrations (
    id                BIGINT       NOT NULL AUTO_INCREMENT,
    student_id        BIGINT       NOT NULL,
    workshop_id       BIGINT       NOT NULL,
    workshop_title    VARCHAR(255) NOT NULL,
    registration_date DATE         NOT NULL,
    status            VARCHAR(20)  NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uk_student_workshop (student_id, workshop_id)
);
