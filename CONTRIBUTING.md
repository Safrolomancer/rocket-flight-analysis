# Contributing

Run both build checks in the [README](README.md) before opening a pull request. Keep changes scoped to a coherent development block and update affected documentation.

## Fortran

- Use free-form Fortran 2018 and declare `implicit none (type, external)` in each program and module. Use selective imports with `only`.
- Use `iso_fortran_env` for standard numeric kinds. Use `working_real_kind` for engine real values and specify the kind on real literals.
- Keep each module focused. Default to private visibility and export the public API explicitly.
- Declare `intent` for dummy arguments. Prefer pure procedures for calculations without side effects.
- Return recoverable errors through an explicit result or status. Use `error stop` at executable boundaries and in tests when execution cannot continue.
- Put tests in `engine/test/` and run them through fpm. When adding analysis, cover representative inputs and edge cases, and justify tolerances for floating-point assertions.

## Java

- Follow the [package boundaries](docs/architecture.md). Keep controllers focused on HTTP and services focused on use cases. Use constructor injection for application dependencies.
- Validate API inputs at the boundary and enforce domain invariants in domain types. Use DTOs for the HTTP contract and map typed failures to appropriate HTTP status codes.
- Put JUnit 5 tests under `backend/src/test/java/`. Keep the startup smoke test independent of external services.

## Git workflow

- Start each future development block on one feature branch from `main` and open one pull request for it.
- Use [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) for commit messages and the squash commit title.
- Merge using **Squash and merge** after review and successful CI.
- Keep credentials, private keys, local environment files, and raw measurement data out of Git.
