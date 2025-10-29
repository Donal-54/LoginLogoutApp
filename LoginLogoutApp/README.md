# LoginLogoutApp

Secure login/logout module using Java, JSP, Servlets, MySQL, BCrypt, and Tomcat.

## Prerequisites
- JDK 8+
- Maven 3.8+
- MySQL 8+

## Database Setup
```
mysql -u root -p < src/main/resources/schema.sql
```
Or manually:
```
CREATE DATABASE IF NOT EXISTS userdb;
USE userdb;
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) UNIQUE NOT NULL,
  password VARCHAR(100) NOT NULL
);
-- Optional demo user: password is "password"
INSERT INTO users (username, password)
VALUES ('demo', '$2a$12$w5TtS36s8bN1aHqg0m3b5u8r2qRjI4f6mV3Qy5o1eU9bT0q7m5fW2');
```

## Configuration
Defaults (override via environment variables):
- `DB_URL=jdbc:mysql://localhost:3306/userdb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC`
- `DB_USER=root`
- `DB_PASSWORD=` (empty)

Windows PowerShell:
```
setx DB_URL "jdbc:mysql://localhost:3306/userdb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC"
setx DB_USER "root"
setx DB_PASSWORD "your_password"
```
Reopen terminal after `setx`.

## Build & Run
```
cd LoginLogoutApp
mvn clean package
mvn tomcat7:run
```

Open:
- `http://localhost:8080/LoginLogoutApp/login.jsp`

## Test
- Login with `demo` / `password`, or self-register at `/register.jsp`.

## Security
- Passwords hashed with BCrypt.
- Session timeout set to 30 minutes (also in `web.xml`).
- In production, use HTTPS and secure cookies.
