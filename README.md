# Rocket Flight Analysis

A backend for analyzing recorded model rocket flight data, atmospheric observations, and experimental measurement uncertainty. Phase 01 establishes the repository, component boundaries, and build checks. The current Fortran executable reports the working numeric precision, and the Java service exposes a health endpoint.

## Architecture

The monorepo contains two independent builds. Numerical processing belongs in the Fortran engine. REST interfaces, input validation, application services, persistence, and engine orchestration belong in the Spring Boot backend. MySQL is the planned relational store. The Java service currently starts independently of the engine and database. See [Architecture](docs/architecture.md).

| Path | Purpose |
| --- | --- |
| `engine/` | Fortran library, smoke executable, and precision test |
| `backend/` | Spring Boot application, Maven Wrapper, and HTTP health test |
| `infrastructure/` | Docker Compose configuration for local MySQL |
| `docs/` | Component boundaries and persistence strategy |
| `scripts/` | Fortran build and test entry point used locally and in CI |
| `data/samples/` | Guidance for adding shareable test fixtures |
| `.github/workflows/` | Independent Fortran and Java CI jobs |

## Development requirements

- GNU Fortran with Fortran 2018 support and fpm 0.13.0. CI uses GNU Fortran 15.
- Java 21 LTS and `unzip` for Maven Wrapper setup on Unix. The wrapper downloads and verifies Maven 3.9.15 on first use. Spring Boot 3.5 manages the web, Actuator, and JUnit 5 dependencies.
- Docker with Compose is optional for local MySQL 8.4. Spring Data JPA and Flyway will be added when persistence starts.

## Build and test

Run these commands from the repository root. The Fortran script builds and runs the executable, then runs the fpm test. Maven verifies the build and packages an executable JAR. The JUnit 5 smoke test starts the backend on an ephemeral port and checks the health response over HTTP.

```sh
./scripts/check-engine.sh
./backend/mvnw -f backend/pom.xml --batch-mode --no-transfer-progress verify
```

To check the packaged backend, start it from the repository root and query it from a second terminal. The response is `{"status":"UP"}`. Stop the process with Ctrl+C.

```sh
java -jar backend/target/rocket-flight-analysis-0.1.0-SNAPSHOT.jar
```

```sh
curl --fail --silent --show-error http://localhost:8080/actuator/health
```

## Optional local MySQL

Copy the environment template and enter separate local passwords for the root and application users. The Compose service binds to loopback and stores its files in a named volume.

```sh
cp .env.example .env
```

```sh
docker compose --env-file .env -f infrastructure/compose.yaml config --quiet
docker compose --env-file .env -f infrastructure/compose.yaml up -d mysql
docker compose --env-file .env -f infrastructure/compose.yaml down
```

## Roadmap and current limitations

- Define recorded-measurement formats, units, validation rules, and shareable fixtures.
- Add numerical analysis of recorded observations and experimental uncertainty, then connect it to application services.
- Add versioned schema migrations, persistence tests, and data APIs.
- Reserve TypeScript and React for a future frontend.

Phase 01 provides a health endpoint and a Fortran precision check. Telemetry processing, uncertainty calculations, schema migrations, and the Java-to-Fortran interface remain future work. Trajectory prediction, propulsion models, landing forecasts, and flight control are outside Phase 01.

See [Contributing](CONTRIBUTING.md) for coding and Git conventions.

The Maven Wrapper scripts retain their Apache [license](backend/.mvn/wrapper/LICENSE) and [notice](backend/.mvn/wrapper/NOTICE).
