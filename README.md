# College Management System

A Spring Boot project for managing student and faculty records in the CSE, ECE, and IT departments.

## Technologies

- Java 17
- Spring Boot
- Spring Data JPA
- PostgreSQL
- HTML, CSS, and JavaScript

## Requirements

- Java 17
- PostgreSQL

## Setup

1. Create a PostgreSQL database named `departments`.
2. Set the `DB_PASSWORD` environment variable to your PostgreSQL password.
3. Open a terminal in the project folder and run:

   ```powershell
   .\\mvnw.cmd spring-boot:run
   ```

4. Open [http://localhost:8080](http://localhost:8080) in your browser.

The database connection settings are in `src/main/resources/application.properties`.
