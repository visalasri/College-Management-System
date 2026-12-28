# College Management System

A small Spring Boot application for managing student and faculty records across three departments: CSE, ECE and IT. The project includes a simple HTML interface and a PostgreSQL-backed Java backend.

I built this project to practise connecting a web interface to a Java backend and storing department records in a database.

## Current features

- A home page where the user can choose a department.
- Student record creation and listing for CSE, ECE and IT.
- Faculty record creation, listing and lookup by ID for each department.
- PostgreSQL database access through Spring Data JPA.
- Separate request and response classes for student API operations.

## Technologies

- Java 17
- Spring Boot 3.5.4
- Spring Web
- Spring Data JPA
- PostgreSQL
- Maven
- HTML, CSS and Bootstrap

## Project structure

```text
src/
  main/
    java/com/collegemgmt/College/Management/System/
      config/       Application entry point
      controller/   HTTP endpoints
      dto/          Student request and response classes
      model/        JPA entity classes
      repository/   Spring Data repositories
    resources/
      application.properties
      static/       HTML pages and images
  test/             Spring Boot test source
pom.xml
mvnw
mvnw.cmd
```

## Requirements

- JDK 17
- PostgreSQL
- A database named `departments` (or update the datasource URL to use another database)
- Maven is optional because the repository includes the Maven wrapper

## Running locally

1. Clone the repository.
2. Create a PostgreSQL database named `departments`.
3. Open `src/main/resources/application.properties` and set the datasource URL, username and password to match your local PostgreSQL setup. Do not commit your real database password.
4. From the project root, run:

   Windows:

   ```powershell
   .\mvnw.cmd spring-boot:run
   ```

   macOS/Linux:

   ```bash
   ./mvnw spring-boot:run
   ```

5. Open [http://localhost:8080](http://localhost:8080).

## API routes currently present

### Students

| Method | Route | Purpose |
| --- | --- | --- |
| POST | `/students` | Add a student. The JSON body includes `rno`, `name`, `branch` and optionally `cgpa`. |
| GET | `/students?branch=CSE` | List students for the selected branch. Use `ECE` or `IT` as well. |

Example request:

```json
{
  "rno": 101,
  "name": "Sample Student",
  "branch": "CSE",
  "cgpa": 8.2
}
```

### Faculty

The following routes support listing faculty, looking up one record by ID and adding a faculty record:

- `/cse/faculty`
- `/ece/faculty`
- `/it/faculty`

Use GET on the route to list records, GET on `/{id}` to look up one record, and POST to add a record.

## Current limitations

This is a learning project and is not ready to be used as a production college system.

- Authentication and role-based access are not implemented.
- Input validation is limited and needs improvement.
- CORS is currently open on the REST controllers.
- Database settings need to be moved to environment-based configuration before deployment.
- Student CGPA is represented differently in the CSE and other department entity classes; this should be made consistent.
- Automated tests need to be added for the API behaviour.

## Next improvements

I plan to improve validation, make the data model more consistent, add tests and move sensitive configuration out of the source code.
