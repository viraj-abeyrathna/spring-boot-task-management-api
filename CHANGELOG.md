# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2025-09-30

### Added
- Initial release of Spring Boot Task Management API
- Complete CRUD operations for tasks
- PostgreSQL database integration with Docker
- Clean Architecture implementation
- Input validation with custom error handling
- Global exception handling
- DTO pattern for request/response
- Comprehensive documentation

### Features
- Create, Read, Update, Delete tasks
- Filter tasks by status
- Task status enum (TODO, IN_PROGRESS, COMPLETED, CANCELLED)
- Task priority enum (LOW, MEDIUM, HIGH, URGENT)
- Automatic timestamp tracking (createdAt, updatedAt)
- Docker Compose for PostgreSQL

### Technical Stack
- Spring Boot 3.3.4
- Java 17
- Gradle
- PostgreSQL 15
- Spring Data JPA
- Lombok
- Docker

## [Unreleased]

### Planned Features
- Pagination and sorting
- Search functionality
- Unit and integration tests
- Spring Security integration
- Swagger/OpenAPI documentation
- Caching with Redis
- Enhanced logging

---

[1.0.0]: https://github.com/yourusername/spring-boot-task-management-api/releases/tag/v1.0.0
