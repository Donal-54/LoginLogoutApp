-- Database schema for LoginLogoutApp
CREATE DATABASE IF NOT EXISTS userdb;
USE userdb;

CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) UNIQUE NOT NULL,
  password VARCHAR(100) NOT NULL
);

-- Optional demo user (password: password)
-- Note: change the hash if you prefer a different demo password
INSERT INTO users (username, password)
VALUES ('demo', '$2a$12$w5TtS36s8bN1aHqg0m3b5u8r2qRjI4f6mV3Qy5o1eU9bT0q7m5fW2');


