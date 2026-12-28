# College Management System

A Spring Boot project for managing student and faculty records in the CSE, ECE, and IT departments.

## Technologies

- Java 17
- Spring Boot
- Spring Data JPA
- PostgreSQL
- HTML, CSS, and JavaScript

## Setup

1. Install Java 17 and PostgreSQL.
2. Create a PostgreSQL database named `departments`.
3. In PowerShell, set your database password:

   ```powershell
   $env:DB_PASSWORD="your_password"
   ```

4. Run the application from the project folder:

   ```powershell
   .\mvnw.cmd spring-boot:run
   ```

5. Open http://localhost:8080 in your browser.
