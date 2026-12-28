# College Management System

This is a Spring Boot project for keeping student and faculty records for the CSE, ECE and IT departments. It has HTML pages for choosing a department and working with records, along with REST endpoints backed by PostgreSQL.

## Built with

- Java 17
- Spring Boot
- Spring Data JPA
- PostgreSQL
- HTML, CSS and Bootstrap
- Maven

## Run the project

You need JDK 17 and PostgreSQL.

1. Create a PostgreSQL database named `departments`.
2. Set the database password in your terminal before starting the app.

   PowerShell:

   ```powershell
   $env:DB_PASSWORD="your_postgres_password"
   ```

   If your PostgreSQL username or database URL is different, set `DB_USERNAME` or `DB_URL` too.

3. From the project folder, run:

   ```powershell
   .\mvnw.cmd spring-boot:run
   ```

4. Open [http://localhost:8080](http://localhost:8080).

The Maven Wrapper uses the Maven version listed in `.mvn/wrapper/maven-wrapper.properties`, so Maven does not need to be installed separately.

## Main pages

The home page links to the department pages. The HTML files are in `src/main/resources/static`.

## API routes

Student records can be accessed through the shared `/students` endpoint by passing a department in the `branch` query parameter. There are also department-specific student endpoints:

- `/cse/students`
- `/ece/students`
- `/it/students`

The department-specific student endpoints support adding, listing, viewing by roll number, updating and deleting records.

Faculty endpoints are available for each department:

- `/cse/faculty`
- `/ece/faculty`
- `/it/faculty`

Each faculty endpoint supports listing records, viewing one record by ID and adding a record.

## Things to improve

- Add input validation for student and faculty data.
- Restrict the current open CORS settings.
- Add tests for the API endpoints.
- Use one consistent type for CGPA across all student entities.
- Review the database schema and update behaviour before using real data.
