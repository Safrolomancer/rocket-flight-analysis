# Architecture

## Component boundaries

| Component | Responsibility |
| --- | --- |
| Fortran engine | Numerical processing of recorded observations using explicit units and documented precision when algorithms are introduced. The library owns computational code, the executable is an entry point, and fpm tests exercise the public API. |
| Java backend | HTTP contracts, request validation, use cases, and orchestration. The health endpoint currently reports application startup status. |
| MySQL | Future relational storage for experimental records and analysis results. Docker Compose provides an opt-in local instance. |

The backend is one deployable application. Keep HTTP, database, and serialization concerns outside the Fortran library. When adding engine integration, define the needed operation in the application layer and implement it through an adapter. Keep data exchange, engine errors, and unit conversion explicit at that boundary. Choose the transport when the first use case establishes its data and execution requirements.

## Java package organization

Add packages under `com.safrolomancer.rocketflightanalysis` when their first implementation lands.

| Package | Responsibility |
| --- | --- |
| `api` | Controllers, request and response DTOs, request validation, and HTTP error mapping |
| `application` | Use-case services and the interfaces they need for persistence and computation |
| `domain` | Domain entities, value types, invariants, and domain exceptions |
| `persistence` | Spring Data repositories, JPA mappings, and persistence adapters |
| `engine` | Adapter for Fortran invocation and translation of results and errors |
| `config` | Spring configuration and typed external settings |

## Persistence

When the first persistent use case lands, add Spring Data JPA, MySQL Connector/J, Flyway, and Flyway's MySQL module using the Spring Boot-managed versions. Keep database settings external and scope them to database-enabled runs. Use an application account distinct from the MySQL root account.

Store versioned SQL migrations in `backend/src/main/resources/db/migration/`. Flyway owns schema changes. Configure Hibernate schema validation against the migrated database and exercise migrations with MySQL in persistence integration tests. Keep the health smoke test independent of a database connection.
