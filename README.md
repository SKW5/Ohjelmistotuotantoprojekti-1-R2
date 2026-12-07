# Student Timetable

## 1. Project Title & Overview

Student Timetable is a Java desktop application that helps students organize their weekly schedules and personal events.
It provides a weekly timetable where users can view events and manage their own schedule.
Visitors can open the timetable without signing in, while registered users can create an account and manage their events and profile.
Events include a title, date, start and end times, location, and colour.
The application uses Java 21, JavaFX, Maven, JDBC, and MariaDB, with Docker Compose available for running the application and database together.
The interface supports English, Finnish, Arabic, and Japanese.
The project was organized into eight two-week sprints, for a total duration of 16 weeks.

## 2. Product Vision

The project vision is to give students a clear place to organize their study timetable and personal commitments, making it easier to plan their time and keep track of events.

### Main goals

- Provide an overview of a student's weekly schedule.
- Allow users to add, edit, and delete personal events.
- Keep user and event information in a MariaDB database.
- Support users who prefer different interface languages.
- Provide event reminders and a straightforward desktop interface.

### Key features

- Account registration and login.
- Guest access to the timetable without signing in.
- Weekly calendar displaying events by day and time.
- Event creation, editing, and deletion, including location and colour.
- Profile editing for username, email address, and major.
- In-app reminders for upcoming events, with an option to enable or disable them.
- Interface localization in English, Finnish, Arabic, and Japanese; Arabic uses a right-to-left layout.

### Definition of success

The project vision defines success as delivering a functional Student Timetable system within the project timeline, making schedule management easier, and using feedback gathered during development to improve the product. Acceptance-test results and quality findings are documented in the [Sprint 7 UAT results](Documents/muut/UAT-chart.xlsx) and the [heuristic evaluation](Documents/muut/Nielsen_Heuristic_Evaluation_1.pdf).

The original project vision is available in [Vision Statement](Documents/muut/Vision_Statement.pdf).

## 3. Project Plan & Sprint Structure

The team used an iterative, sprint-based development process. The project was divided into eight sprints, each lasting two weeks. The total planned project duration was 16 weeks.

| Sprint | Focus | Main goal |
| --- | --- | --- |
| 1 | Project planning and vision | Establish the project, define the vision and user stories, and set up the project repository and planning tools. |
| 2 | Requirements and database | Establish the initial requirements, database structure, Maven project, UI design, and tests. |
| 3 | UI implementation and CI | Implement the main JavaFX views, connect the application to MariaDB, and configure Jenkins. |
| 4 | Docker containerization | Package the application and database for running with Docker Compose. |
| 5 | UI localization | Localize the interface and add language switching, including Arabic right-to-left layout. |
| 6 | Database localization | Support Unicode data storage and verify database localization; refactor existing code. |
| 7 | Quality assurance | Execute acceptance tests, perform a heuristic evaluation, and review code quality. |
| 8 | Documentation and finalization | Gather the technical documentation and finalize the project documentation. |

## 4. Sprint 1 – Project Planning & Vision

Sprint 1 established the project and its scope. The team created the GitHub repository and Trello board, selected the project topic, discussed the requirements, wrote user stories, and prepared the product vision. The team also evaluated the implementation effort of the planned features.

The planned scope centered on a weekly student timetable, personal events, event colours, notifications, and a clear calendar overview. The project vision describes the target users and the intended use of the application. The Sprint 1 report records the team's feature-effort evaluation.

- **Planning material:** [Vision Statement](Documents/muut/Vision_Statement.pdf).
- **Sprint review:** [Sprint 1 Report](Documents/Sprint-reports/Sprint-1-Report.pdf).

## 5. Sprint 2 – Requirements & Database

Sprint 2 focused on creating the technical foundation for the application. The team created the initial database structure, designed the user interface in Figma, organized the Maven project, added JaCoCo, created unit tests, and started the backend implementation.

### Functional requirements

The core requirements cover account registration and login, guest access, a weekly timetable, event creation and editing, profile information, and reminders. The database is used to store user accounts and timetable events.

### Design diagrams

- [Use Case Diagram](Documents/projekti-uml/projekti-usecase.png)
- [ER Diagram](Documents/projekti-uml/ER-diagram.png)

### Database implementation

The application uses MariaDB through JDBC. The initial schema is defined in [`Database/create.sql`](Database/create.sql) and creates the following tables:

- `users` – account information and password hashes.
- `timetable_events` – events associated with a user.
- `reminders` – reminder records associated with users and events.

Foreign keys connect events and reminders to their owning records, with cascading deletion configured in the schema.

### Unit testing

JUnit is used for automated tests, and JaCoCo is configured to measure code coverage. Tests are organized under `src/test/java/` and cover model classes, service logic, repositories, and JavaFX application behaviour.

- **Sprint review:** [Sprint 2 Report](Documents/Sprint-reports/Sprint-2-Report.pdf).

## 6. Sprint 3 – UI Implementation & CI

Sprint 3 developed the main application screens and connected the user interface to the database and application logic.

### UI framework and design

The user interface is implemented with JavaFX Controls 21.0.6. Styling is defined in [`src/main/resources/styles.css`](src/main/resources/styles.css), and the application includes the DM Serif Display font files in `src/main/resources/Fonts/`.

### Implemented screens

- Landing screen and guest entry.
- Login screen.
- Registration screen.
- Weekly timetable view.
- Settings view for profile information and reminder preferences.
- Event creation and editing dialog.

### Code coverage and testing tools

JUnit is used for automated tests and JaCoCo for coverage reporting. The Sprint 3 report records the addition of JaCoCo and automated tests.

### Jenkins pipeline

The [`Jenkinsfile`](Jenkinsfile) defines the following stages:

1. **Checkout** – checks out the `main` branch from the project repository.
2. **Build** – runs `mvn clean install`.
3. **Test** – runs `mvn test`.
4. **Code Coverage** – runs `mvn jacoco:report`.
5. **Publish Test Results** – publishes the Maven Surefire XML test reports.
6. **Publish Coverage Report** – publishes the JaCoCo coverage report.

- **Sprint review:** [Sprint 3 Report](Documents/Sprint-reports/Sprint-3-Report.pdf).

## 7. Sprint 4 – Docker Containerization

Docker is used to package the JavaFX application and run it together with its MariaDB database. Docker Compose starts the services in the same Compose network and waits for the database health check before starting the application. Docker Compose is used successfully for the project, as confirmed by the project team.

### Containerized services

- **`application`** – builds the Java application from the repository `Dockerfile` and launches it with the JavaFX Maven plugin.
- **`database`** – runs MariaDB 11.4, initializes the schema from `Database/create.sql`, and stores database files in the persistent `database-data` volume.

### Docker configuration

The [`Dockerfile`](Dockerfile) uses Maven 3.9 with Eclipse Temurin 21, installs the native libraries needed by JavaFX, downloads Maven dependencies, packages the application, and starts it with `mvn javafx:run`.

The [`docker-compose.yml`](docker-compose.yml) defines both services. The database is exposed on host port `13307` and listens on port `3306` inside the Compose network. The application connects to the database using the Compose service name `database`. The database service has a health check, and the application depends on that health check. The JavaFX application also requires a working display connection through the `DISPLAY` environment variable.

### Run with Docker Compose

From the repository root:

```bash
docker compose up --build
```

Stop the services with `Ctrl+C` or run `docker compose down` in another terminal. Database contents remain in the `database-data` volume when the containers are stopped.


## 8. Sprint 5 – UI Localization

Sprint 5 focused on preparing the JavaFX interface for localization and implementing language switching. The supported interface languages are:

- English (`en-GB`)
- Finnish (`fi-FI`)
- Arabic (`ar-EG`)
- Japanese (`ja-JP`)

Localization is implemented with the JDK `ResourceBundle`, `MessageFormat`, `NumberFormat`, and date/time formatters. Translation catalogs are stored in `src/main/resources/i18n/`:

- [`messages.properties`](src/main/resources/i18n/messages.properties) – English and fallback catalog.
- [`messages_fi.properties`](src/main/resources/i18n/messages_fi.properties) – Finnish.
- [`messages_ar.properties`](src/main/resources/i18n/messages_ar.properties) – Arabic.
- [`messages_ja.properties`](src/main/resources/i18n/messages_ja.properties) – Japanese.

The localization implementation is coordinated by [`I18n.java`](src/main/java/com/example/timetable/i18n/I18n.java). Users can change the language in the interface, and the selected language is saved using Java Preferences and restored at startup. Arabic uses right-to-left orientation; the other supported languages use left-to-right orientation. User-entered content such as event titles and locations is kept in its original language and is not translated.

- **Planning/implementation documentation:** [Localization documentation](Documents/muut/LOCALIZATION.pdf) and [Localization strings](Documents/muut/LOCALIZATION-STRINGS.pdf).
- **Sprint review:** [Sprint 5 Report](Documents/Sprint-reports/Sprint-5-Report.pdf).

## 9. Sprint 6 – Database Localization

Sprint 6 focused on making database storage support user-entered text in different writing systems and on cleaning up existing code. The goal was to preserve user text in its original language rather than translate it in the database.

### Language and region-specific data

The database stores user-entered text, including usernames, event titles, locations, and profile majors, without translating it. Dates and times remain typed database values and are formatted for display at the user-interface boundary according to the selected language.

### Schema and migration changes

The schema and the Docker Compose database configuration explicitly use `utf8mb4` and `utf8mb4_unicode_ci` for new installations. The repository includes:

- [`Database/create.sql`](Database/create.sql) – schema creation with explicit Unicode character set and collation.
- [`Database/migrations/006_utf8mb4.sql`](Database/migrations/006_utf8mb4.sql) – migration for converting an existing schema to `utf8mb4`.
- [`Database/check-localization.sql`](Database/check-localization.sql) – checks the database, table, and column character sets and collations.

Event titles and locations are stored as user-entered text.

### Validation approach

The database localization report describes testing the migration on a separate test database containing legacy character-set tables. The verification checked that text values, identifiers, primary and unique keys, and foreign-key cascade behaviour were preserved. An opt-in integration test also checks that Unicode event titles and locations can be saved and read back through the application's repository layer.

- **Planning document:** [Database Localization Plan](Documents/muut/database-localization-plan.pdf).
- **Implementation report:** [Database Localization Report](Documents/muut/database-localization-report.pdf).
- **Sprint review:** [Sprint 6 Report](Documents/Sprint-reports/Sprint-6-Report1.pdf).

## 10. Sprint 7 – Quality Assurance

Sprint 7 focused on functional and non-functional quality assurance. The team executed acceptance tests, performed a heuristic usability evaluation, recorded issues, ran the automated test suite, and reviewed the SonarQube analysis.

### SonarQube and code quality

The [SonarQube analysis report](Documents/muut/Sonarqube%20analysis.pdf) records the following results and observations:

- JaCoCo measured 88% test coverage.
- SonarQube reported 76% coverage for the main code. The report explains that the initial 43.8% project-overview figure was affected by test sources being included as production sources in the scanner configuration.
- Reported code duplication was 1.6%.
- SonarQube reported 87 reliability issues; the analysis identifies 85 as JavaFX styling properties incorrectly interpreted as CSS properties.
- The analysis also identifies an email-validation regular-expression issue and a debug error message for review.

The repository's SonarQube settings are in [`sonar-project.properties`](sonar-project.properties).

### Functional and non-functional testing

The [Acceptance Test Plan](Documents/muut/acceptance-test-plan.pdf) defines 16 test cases covering registration and login, guest access, event management, profile settings, localization, usability, performance, and reliability. The final results are in [UAT-chart.xlsx](Documents/muut/UAT-chart.xlsx).

The final UAT chart records:

| Test case | Roope | Aleksi | Kirill |
| --- | --- | --- | --- |
| FT-06 – Event reminders | Failed | Failed | Failed |
| LT-01 – Language switching and input preservation | Partially Failed | Pass | Pass |
| All other acceptance test cases | Pass | Pass | Pass |

The heuristic evaluation recorded 20 usability issues: one severity-4 issue, six severity-3 issues, ten severity-2 issues, and three severity-1 issues.

The database localization report records a final automated test run with `DB_LOCALIZATION_TEST=true`: 69 tests, zero failures, and zero errors.

### Performance testing

The acceptance plan's PT-01 test repeats login, event saving, and weekly timetable loading 20 times each. The expected result is that each operation completes in one second or less. The UAT chart marks PT-01 as passed by all three testers.

### QA documents

- [Sprint 7 Report](Documents/Sprint-reports/Sprint-7-Report.pdf)
- [Acceptance Test Plan](Documents/muut/acceptance-test-plan.pdf)
- [Final UAT results](Documents/muut/UAT-chart.xlsx)
- [Nielsen Heuristic Evaluation](Documents/muut/Nielsen_Heuristic_Evaluation_1.pdf)
- [SonarQube Analysis](Documents/muut/Sonarqube%20analysis.pdf)

## 11. Sprint 8 – Documentation & Finalization

The project repository contains the application source, database scripts, sprint review reports, quality and localization documents, and design diagrams. The package diagram is used as the project's architecture overview:

- [Package Diagram – Project Architecture](Documents/projekti-uml/pakkauskaavio.png)

Other available technical diagrams:

- [Class Diagram](Documents/projekti-uml/luokkakaavio.png)
- [Activity Diagram](Documents/projekti-uml/aktiviteettikaavio.png)
- [Sequence Diagram](Documents/projekti-uml/timetable_sekvenssikaavio2.jpg)
- [Use Case Diagram](Documents/projekti-uml/projekti-usecase.png)
- [ER Diagram](Documents/projekti-uml/ER-diagram.png)

Technical documentation is also available in the localization, database localization, acceptance testing, heuristic evaluation, and SonarQube reports linked in the preceding sections.


## 12. How to Run the Project

### Prerequisites

For a local Maven run:

- JDK 21.
- Apache Maven 3.9 or a compatible version.
- MariaDB 11.4 or a compatible MariaDB version.
- A desktop environment capable of displaying a JavaFX application.

For the Docker Compose run:

- Docker Engine.
- Docker Compose plugin.
- A working host display connection for the JavaFX window.

### Run locally with Maven

1. Start MariaDB and create the database schema from the repository root:

   ```bash
   mariadb -u root -p < Database/create.sql
   ```

2. Configure `DB_URL`, `DB_USER`, and `DB_PASSWORD` for a MariaDB account that has permission to access the `student_timetable` database. For example, in a Bash-compatible shell:

   ```bash
   export DB_URL='jdbc:mariadb://localhost:3306/student_timetable'
   export DB_USER='your_mariadb_user'
   export DB_PASSWORD='your_mariadb_password'
   ```

   The application defaults in `Main.java` are `jdbc:mariadb://localhost:3306/student_timetable`, `student`, and `student` when the corresponding environment variables are not set.

3. Build and launch the JavaFX application:

   ```bash
   mvn clean javafx:run
   ```

### Run with Docker Compose

Docker Compose builds the JavaFX application image and starts the MariaDB and application services:

```bash
docker compose up --build
```

The JavaFX application needs an X11 server running on the host to display its window. On Windows, start an X server such as Xming (or another compatible X server) before running Docker Compose. The Compose configuration defaults `DISPLAY` to `host.docker.internal:0.0`; configure the X server to accept connections from the application container. If your X server uses a different address or display number, set the `DISPLAY` environment variable accordingly before starting Compose.

The Compose file supports the `DB_PASSWORD` and `DB_ROOT_PASSWORD` environment variables. If they are not set, the local Compose defaults are used. Stop the services with:

```bash
docker compose down
```

The `database-data` volume keeps database files between container restarts. Removing the volume also removes the stored database data.

## 13. Testing Instructions

### Run the automated tests

From the repository root:

```bash
mvn clean test
```

The test suite uses JUnit Jupiter and includes model, service, repository, application-startup, and JavaFX UI tests. JavaFX UI tests use OpenJFX Monocle for headless execution.

Maven Surefire test results are written under:

```text
target/surefire-reports/
```

JaCoCo coverage is generated at:

```text
target/site/jacoco/index.html
```

### Run the opt-in database localization integration test

The database-backed localization integration test is enabled with `DB_LOCALIZATION_TEST=true` and requires a reachable test database with the expected schema and credentials. Configure `DB_URL`, `DB_USER`, and `DB_PASSWORD` for that database, then run:

```bash
export DB_LOCALIZATION_TEST=true
mvn test
```

This test writes and reads Unicode event content through the application and rolls back its inserted rows. Use a test database rather than a production database.

### Performance acceptance test

The documented PT-01 acceptance test is performed by repeating each of the following operations 20 times and recording the duration:

1. Log in.
2. Save an event.
3. Load a week in the timetable.

The acceptance criterion is one second or less for each operation. The final UAT chart records this test as passed by all three testers.

## 14. Repository Structure

```text
.
├── Database/
│   ├── create.sql
│   ├── check-localization.sql
│   └── migrations/
│       └── 006_utf8mb4.sql
├── Documents/
│   ├── Sprint-reports/
│   ├── muut/
│   └── projekti-uml/
├── src/
│   ├── main/
│   │   ├── java/com/example/timetable/
│   │   │   ├── i18n/          # Language and locale handling
│   │   │   ├── model/         # User, profile, and event models
│   │   │   ├── repository/    # JDBC persistence
│   │   │   ├── service/       # Application services
│   │   │   └── ui/            # JavaFX views and dialogs
│   │   └── resources/
│   │       ├── Fonts/
│   │       ├── i18n/          # Translation catalogs
│   │       └── styles.css
│   └── test/java/com/example/timetable/
├── Dockerfile
├── docker-compose.yml
├── Jenkinsfile
├── pom.xml
├── sonar-project.properties
└── README.md
```

## 15. Authors

- Roope Rajala
- Aleksi Nippula
- Kirill Aaltonen

**Course:** Ohjelmistotuotantoprojekti 1 + 2
