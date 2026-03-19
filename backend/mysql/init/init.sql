CREATE DATABASE IF NOT EXISTS userdb;

USE userdb;

CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(60) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    role ENUM('USER', 'ADMIN') NOT NULL,
    enabled BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL
);

CREATE USER IF NOT EXISTS 'marco'@'%' IDENTIFIED BY '123456789';

GRANT ALL PRIVILEGES ON userdb.* TO 'marco'@'%';

FLUSH PRIVILEGES;

INSERT INTO users (username, password, email, role)
VALUES ('admin',"$2a$12$ln/GNg9qjNaRF8I9s7Sj3uC1mOuD7IXRaNxL7/kil/7KIN15x3mAe", 'admin@example.com', 'ADMIN');