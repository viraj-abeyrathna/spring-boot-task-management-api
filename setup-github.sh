#!/bin/bash

# Spring Boot Task Management API - GitHub Repository Setup Script
# This script creates all necessary files for publishing to GitHub

echo "🚀 Setting up GitHub repository files..."
echo ""

# Create .gitignore
echo "📝 Creating .gitignore..."
cat > .gitignore << 'EOF'
# Gradle
.gradle/
build/
!gradle/wrapper/gradle-wrapper.jar
!**/src/main/**/build/
!**/src/test/**/build/

# IntelliJ IDEA
.idea/
*.iws
*.iml
*.ipr
out/
!**/src/main/**/out/
!**/src/test/**/out/

# Eclipse
.apt_generated
.classpath
.factorypath
.project
.settings
.springBeans
.sts4-cache
bin/
!**/src/main/**/bin/
!**/src/test/**/bin/

# NetBeans
/nbproject/private/
/nbbuild/
/dist/
/nbdist/
/.nb-gradle/

# VS Code
.vscode/

# macOS
.DS_Store

# Windows
Thumbs.db

# Application
*.log
*.pid
*.gz
*.tmp

# Database
*.db
*.sqlite

# Environment
.env
.env.local
EOF

# Create LICENSE
echo "📝 Creating LICENSE (MIT)..."
cat > LICENSE << 'EOF'
MIT License

Copyright (c) 2025 [Your Name]

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
EOF

# Create README.md
echo "📝 Creating README.md..."
cat > README.md << 'EOF'
# 🚀 Spring Boot Task Management API

A complete RESTful CRUD API built with Spring Boot 3, PostgreSQL, and Gradle. This project serves as a comprehensive learning resource for developers transitioning to Spring Boot, especially those from .NET backgrounds.

## 📋 Table of Contents

- [Features](#features)
- [Tech Stack](#tech-stack)
- [Architecture](#architecture)
- [Prerequisites](#prerequisites)
- [Getting Started](#getting-started)
- [API Endpoints](#api-endpoints)
- [Project Structure](#project-structure)
- [Database Schema](#database-schema)
- [Configuration](#configuration)
- [Testing the API](#testing-the-api)
- [Common Issues](#common-issues)
- [Learning Resources](#learning-resources)
- [Contributing](#contributing)
- [License](#license)

## ✨ Features

- ✅ Complete CRUD operations (Create, Read, Update, Delete)
- ✅ Clean Architecture with layered design
- ✅ PostgreSQL database with Docker support
- ✅ Input validation with custom error handling
- ✅ RESTful API design principles
- ✅ JPA/Hibernate for ORM
- ✅ Lombok for reducing boilerplate code
- ✅ Global exception handling
- ✅ DTO pattern for request/response
- ✅ Gradle build system

## 🛠 Tech Stack

- **Framework:** Spring Boot 3.3.4
- **Language:** Java 17
- **Build Tool:** Gradle
- **Database:** PostgreSQL 15
- **ORM:** Spring Data JPA / Hibernate
- **Containerization:** Docker & Docker Compose
- **Libraries:**
  - Lombok
  - Spring Web
  - Spring Data JPA
  - PostgreSQL Driver
  - Spring Validation

## 🏗 Architecture

This project follows Clean Architecture principles with clear separation of concerns:

```
Controller → Service → Service Implementation → Repository → Repository Implementation → Model
                                                                                          ↓
                                                                                         DTO
```

### Layer Responsibilities:

- **Controller Layer**: Handles HTTP requests/responses
- **Service Layer**: Contains business logic
- **Repository Layer**: Data access and persistence
- **Model Layer**: Entity definitions
- **DTO Layer**: Data transfer objects for API communication
- **Exception Layer**: Custom exceptions and global error handling

## 📦 Prerequisites

Before running this project, ensure you have:

- **Java 17+** installed ([Download](https://adoptium.net/))
- **Docker & Docker Compose** installed ([Download](https://www.docker.com/products/docker-desktop))
- **Git** installed
- **Postman** or **cURL** for API testing (optional)
- An IDE: **IntelliJ IDEA**, **Eclipse**, or **VS Code**

### Verify Installation:

```bash
java -version
docker --version
docker-compose --version
```

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/spring-boot-task-management-api.git
cd spring-boot-task-management-api
```

### 2. Start PostgreSQL with Docker

```bash
docker-compose up -d
```

This will start PostgreSQL on `localhost:5432` with:
- Database: `taskdb`
- Username: `taskuser`
- Password: `taskpass123`

### 3. Build the Project

```bash
./gradlew clean build
```

For Windows:
```bash
gradlew.bat clean build
```

### 4. Run the Application

```bash
./gradlew bootRun
```

Or run from your IDE by executing `TaskApiApplication.java`

The API will be available at: **`http://localhost:8080/api`**

### 5. Verify the Application

Check if the application is running:

```bash
curl http://localhost:8080/api/tasks
```

You should get an empty array `[]` as response.

## 🌐 API Endpoints

Base URL: `http://localhost:8080/api`

| Method | Endpoint | Description | Request Body |
|--------|----------|-------------|--------------|
| POST | `/tasks` | Create a new task | TaskRequestDTO |
| GET | `/tasks` | Get all tasks | - |
| GET | `/tasks?status=TODO` | Get tasks by status | - |
| GET | `/tasks/{id}` | Get task by ID | - |
| PUT | `/tasks/{id}` | Update a task | TaskRequestDTO |
| DELETE | `/tasks/{id}` | Delete a task | - |

### Request/Response Examples

#### Create Task (POST `/tasks`)

**Request:**
```json
{
  "title": "Learn Spring Boot",
  "description": "Complete the CRUD tutorial",
  "status": "TODO",
  "priority": "HIGH",
  "dueDate": "2025-10-15"
}
```

**Response (201 Created):**
```json
{
  "id": 1,
  "title": "Learn Spring Boot",
  "description": "Complete the CRUD tutorial",
  "status": "TODO",
  "priority": "HIGH",
  "dueDate": "2025-10-15",
  "createdAt": "2025-09-30T10:30:00",
  "updatedAt": "2025-09-30T10:30:00"
}
```

#### Get All Tasks (GET `/tasks`)

**Response (200 OK):**
```json
[
  {
    "id": 1,
    "title": "Learn Spring Boot",
    "description": "Complete the CRUD tutorial",
    "status": "TODO",
    "priority": "HIGH",
    "dueDate": "2025-10-15",
    "createdAt": "2025-09-30T10:30:00",
    "updatedAt": "2025-09-30T10:30:00"
  }
]
```

#### Update Task (PUT `/tasks/1`)

**Request:**
```json
{
  "title": "Learn Spring Boot - Updated",
  "description": "Complete the CRUD tutorial with tests",
  "status": "IN_PROGRESS",
  "priority": "URGENT",
  "dueDate": "2025-10-10"
}
```

**Response (200 OK):**
```json
{
  "id": 1,
  "title": "Learn Spring Boot - Updated",
  "description": "Complete the CRUD tutorial with tests",
  "status": "IN_PROGRESS",
  "priority": "URGENT",
  "dueDate": "2025-10-10",
  "createdAt": "2025-09-30T10:30:00",
  "updatedAt": "2025-09-30T11:45:00"
}
```

#### Delete Task (DELETE `/tasks/1`)

**Response (204 No Content)**

### Enums

**TaskStatus:**
- `TODO`
- `IN_PROGRESS`
- `COMPLETED`
- `CANCELLED`

**TaskPriority:**
- `LOW`
- `MEDIUM`
- `HIGH`
- `URGENT`

## 📁 Project Structure

```
src/main/java/com/taskmanagement/taskapi/
├── controller/
│   └── TaskController.java              # REST endpoints
├── service/
│   ├── TaskService.java                 # Service interface
│   └── impl/
│       └── TaskServiceImpl.java         # Service implementation
├── repository/
│   ├── TaskRepository.java              # Repository interface
│   ├── TaskJpaRepository.java           # Spring Data JPA repository
│   └── impl/
│       └── TaskRepositoryImpl.java      # Repository implementation
├── model/
│   ├── Task.java                        # Entity class
│   ├── TaskStatus.java                  # Status enum
│   └── TaskPriority.java                # Priority enum
├── dto/
│   ├── TaskRequestDTO.java              # Request DTO
│   └── TaskResponseDTO.java             # Response DTO
├── exception/
│   ├── ResourceNotFoundException.java   # Custom exception
│   └── GlobalExceptionHandler.java      # Global exception handler
└── TaskApiApplication.java              # Main application class

src/main/resources/
├── application.yml                       # Application configuration
└── static/

docker-compose.yml                        # Docker configuration for PostgreSQL
build.gradle                              # Gradle build configuration
```

## 🗄 Database Schema

**Table: tasks**

| Column | Type | Constraints |
|--------|------|-------------|
| id | BIGINT | PRIMARY KEY, AUTO_INCREMENT |
| title | VARCHAR(100) | NOT NULL |
| description | VARCHAR(500) | |
| status | VARCHAR(20) | NOT NULL |
| priority | VARCHAR(20) | NOT NULL |
| due_date | DATE | |
| created_at | TIMESTAMP | NOT NULL, AUTO |
| updated_at | TIMESTAMP | NOT NULL, AUTO |

## ⚙️ Configuration

### Application Configuration (`application.yml`)

```yaml
spring:
  application:
    name: task-api

  datasource:
    url: jdbc:postgresql://localhost:5432/taskdb
    username: taskuser
    password: taskpass123
    driver-class-name: org.postgresql.Driver

  jpa:
    hibernate:
      ddl-auto: update
    show-sql: true
    properties:
      hibernate:
        format_sql: true
        dialect: org.hibernate.dialect.PostgreSQLDialect

server:
  port: 8080
  servlet:
    context-path: /api
```

### Environment Variables (Optional)

You can override configuration using environment variables:

```bash
export DB_URL=jdbc:postgresql://localhost:5432/taskdb
export DB_USERNAME=taskuser
export DB_PASSWORD=taskpass123
export SERVER_PORT=8080
```

## 🧪 Testing the API

### Using cURL

**Create a task:**
```bash
curl -X POST http://localhost:8080/api/tasks \
  -H "Content-Type: application/json" \
  -d '{
    "title": "My First Task",
    "description": "Testing the API",
    "status": "TODO",
    "priority": "MEDIUM",
    "dueDate": "2025-10-20"
  }'
```

**Get all tasks:**
```bash
curl http://localhost:8080/api/tasks
```

**Get tasks by status:**
```bash
curl http://localhost:8080/api/tasks?status=TODO
```

**Get a specific task:**
```bash
curl http://localhost:8080/api/tasks/1
```

**Update a task:**
```bash
curl -X PUT http://localhost:8080/api/tasks/1 \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Updated Task",
    "description": "Updated description",
    "status": "IN_PROGRESS",
    "priority": "HIGH",
    "dueDate": "2025-10-25"
  }'
```

**Delete a task:**
```bash
curl -X DELETE http://localhost:8080/api/tasks/1
```

### Using Postman

1. Import the endpoints into Postman
2. Set the base URL: `http://localhost:8080/api`
3. Set `Content-Type: application/json` for POST/PUT requests
4. Use the JSON examples above for request bodies

## ❗ Common Issues

### Issue 1: Port 8080 already in use

**Solution:**
```bash
# Find the process using port 8080
lsof -i :8080

# Kill the process (replace PID with actual process ID)
kill -9 PID

# Or change the port in application.yml
server:
  port: 8081
```

### Issue 2: Docker PostgreSQL connection refused

**Solution:**
```bash
# Check if PostgreSQL container is running
docker ps

# Restart the container
docker-compose down
docker-compose up -d

# Check container logs
docker-compose logs postgres
```

### Issue 3: Gradle build fails

**Solution:**
```bash
# Clean and rebuild
./gradlew clean build --refresh-dependencies

# Or use the wrapper
./gradlew wrapper --gradle-version 8.5
```

### Issue 4: "No argument for named parameter" error

**Solution:**
Ensure `@Transactional` annotations are on methods, not the class level in repository implementations.

## 📚 Learning Resources

### For Spring Boot Beginners:
- [Official Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [Spring Data JPA Guide](https://spring.io/guides/gs/accessing-data-jpa/)
- [Baeldung Spring Tutorials](https://www.baeldung.com/spring-boot)

### For .NET Developers:
- [Spring Boot Official Guides](https://spring.io/guides)
- Key concept mappings:
  - `Controller` → `@RestController`
  - `Service` → `@Service`
  - `Entity Framework` → `JPA/Hibernate`
  - `Dependency Injection` → `@Autowired` / Constructor Injection
  - `LINQ` → Java Streams + JPA Queries

## 🎯 Next Steps

Once you're comfortable with this project, try these enhancements:

- [ ] Add pagination and sorting
- [ ] Implement search functionality
- [ ] Add unit tests (JUnit 5)
- [ ] Add integration tests
- [ ] Implement Spring Security (JWT authentication)
- [ ] Add Swagger/OpenAPI documentation
- [ ] Implement caching with Redis
- [ ] Add logging with SLF4J
- [ ] Create a frontend (React/Angular/Vue)
- [ ] Deploy to cloud (AWS/Azure/Heroku)

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**Your Name**
- GitHub: [@yourusername](https://github.com/yourusername)
- LinkedIn: [Your LinkedIn](https://linkedin.com/in/yourprofile)

## ⭐ Show Your Support

If this project helped you learn Spring Boot, please give it a ⭐️!

## 📧 Contact

For questions or feedback, please open an issue or reach out via email.

---

**Happy Coding! 🚀**
EOF

# Create CONTRIBUTING.md
echo "📝 Creating CONTRIBUTING.md..."
cat > CONTRIBUTING.md << 'EOF'
# Contributing to Spring Boot Task Management API

First off, thank you for considering contributing to this project! 🎉

## How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check the existing issues to avoid duplicates. When you create a bug report, include as many details as possible:

- **Use a clear and descriptive title**
- **Describe the exact steps to reproduce the problem**
- **Provide specific examples**
- **Describe the behavior you observed and what you expected**
- **Include screenshots if applicable**
- **Include your environment details** (OS, Java version, etc.)

### Suggesting Enhancements

Enhancement suggestions are tracked as GitHub issues. When creating an enhancement suggestion, include:

- **Use a clear and descriptive title**
- **Provide a detailed description of the suggested enhancement**
- **Explain why this enhancement would be useful**
- **List any similar features in other projects**

### Pull Requests

1. Fork the repo and create your branch from `main`
2. If you've added code that should be tested, add tests
3. Ensure the test suite passes
4. Make sure your code follows the existing code style
5. Write a clear commit message
6. Create a pull request with a clear description

## Development Setup

1. Clone your fork:
```bash
git clone https://github.com/YOUR_USERNAME/spring-boot-task-management-api.git
```

2. Create a branch:
```bash
git checkout -b feature/my-new-feature
```

3. Make your changes and commit:
```bash
git commit -m "Add some feature"
```

4. Push to your fork:
```bash
git push origin feature/my-new-feature
```

5. Create a Pull Request

## Code Style

- Follow Java naming conventions
- Use meaningful variable and method names
- Add comments for complex logic
- Keep methods small and focused
- Follow SOLID principles

## Commit Messages

- Use the present tense ("Add feature" not "Added feature")
- Use the imperative mood ("Move cursor to..." not "Moves cursor to...")
- Limit the first line to 72 characters or less
- Reference issues and pull requests when applicable

## Questions?

Feel free to open an issue with your question!

Thank you for contributing! 🙏
EOF

# Create CHANGELOG.md
echo "📝 Creating CHANGELOG.md..."
cat > CHANGELOG.md << 'EOF'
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
EOF

# Create API_DOCUMENTATION.md
echo "📝 Creating API_DOCUMENTATION.md..."
cat > API_DOCUMENTATION.md << 'EOF'
# API Documentation

## Base URL
```
http://localhost:8080/api
```

## Authentication
Currently, this API does not require authentication. (To be added in future versions)

## Endpoints

### 1. Create Task

**Endpoint:** `POST /tasks`

**Description:** Creates a new task

**Request Headers:**
```
Content-Type: application/json
```

**Request Body:**
```json
{
  "title": "string (required, 3-100 characters)",
  "description": "string (optional, max 500 characters)",
  "status": "enum (required): TODO | IN_PROGRESS | COMPLETED | CANCELLED",
  "priority": "enum (required): LOW | MEDIUM | HIGH | URGENT",
  "dueDate": "date (optional, format: YYYY-MM-DD)"
}
```

**Success Response:**
- **Code:** 201 Created
- **Content:**
```json
{
  "id": 1,
  "title": "Learn Spring Boot",
  "description": "Complete the CRUD tutorial",
  "status": "TODO",
  "priority": "HIGH",
  "dueDate": "2025-10-15",
  "createdAt": "2025-09-30T10:30:00",
  "updatedAt": "2025-09-30T10:30:00"
}
```

**Error Response:**
- **Code:** 400 Bad Request
- **Content:**
```json
{
  "status": 400,
  "errors": {
    "title": "Title is required",
    "status": "Status is required"
  },
  "timestamp": "2025-09-30T10:30:00"
}
```

---

### 2. Get All Tasks

**Endpoint:** `GET /tasks`

**Description:** Retrieves all tasks

**Query Parameters:**
- `status` (optional): Filter by status (TODO, IN_PROGRESS, COMPLETED, CANCELLED)

**Success Response:**
- **Code:** 200 OK
- **Content:**
```json
[
  {
    "id": 1,
    "title": "Learn Spring Boot",
    "description": "Complete the CRUD tutorial",
    "status": "TODO",
    "priority": "HIGH",
    "dueDate": "2025-10-15",
    "createdAt": "2025-09-30T10:30:00",
    "updatedAt": "2025-09-30T10:30:00"
  }
]
```

---

### 3. Get Task by ID

**Endpoint:** `GET /tasks/{id}`

**Description:** Retrieves a specific task by ID

**URL Parameters:**
- `id` (required): Task ID

**Success Response:**
- **Code:** 200 OK
- **Content:**
```json
{
  "id": 1,
  "title": "Learn Spring Boot",
  "description": "Complete the CRUD tutorial",
  "status": "TODO",
  "priority": "HIGH",
  "dueDate": "2025-10-15",
  "createdAt": "2025-09-30T10:30:00",
  "updatedAt": "2025-09-30T10:30:00"
}
```

**Error Response:**
- **Code:** 404 Not Found
- **Content:**
```json
{
  "status": 404,
  "message": "Task not found with id: 1",
  "timestamp": "2025-09-30T10:30:00"
}
```

---

### 4. Update Task

**Endpoint:** `PUT /tasks/{id}`

**Description:** Updates an existing task

**URL Parameters:**
- `id` (required): Task ID

**Request Headers:**
```
Content-Type: application/json
```

**Request Body:**
```json
{
  "title": "string (required, 3-100 characters)",
  "description": "string (optional, max 500 characters)",
  "status": "enum (required): TODO | IN_PROGRESS | COMPLETED | CANCELLED",
  "priority": "enum (required): LOW | MEDIUM | HIGH | URGENT",
  "dueDate": "date (optional, format: YYYY-MM-DD)"
}
```

**Success Response:**
- **Code:** 200 OK
- **Content:**
```json
{
  "id": 1,
  "title": "Learn Spring Boot - Updated",
  "description": "Complete the CRUD tutorial with tests",
  "status": "IN_PROGRESS",
  "priority": "URGENT",
  "dueDate": "2025-10-10",
  "createdAt": "2025-09-30T10:30:00",
  "updatedAt": "2025-09-30T11:45:00"
}
```

**Error Response:**
- **Code:** 404 Not Found
- **Code:** 400 Bad Request

---

### 5. Delete Task

**Endpoint:** `DELETE /tasks/{id}`

**Description:** Deletes a task

**URL Parameters:**
- `id` (required): Task ID

**Success Response:**
- **Code:** 204 No Content

**Error Response:**
- **Code:** 404 Not Found
- **Content:**
```json
{
  "status": 404,
  "message": "Task not found with id: 1",
  "timestamp": "2025-09-30T10:30:00"
}
```

---

## Error Codes

| Code | Description |
|------|-------------|
| 200 | Success |
| 201 | Created |
| 204 | No Content |
| 400 | Bad Request - Validation error |
| 404 | Not Found - Resource doesn't exist |
| 500 | Internal Server Error |

## Data Models

### TaskStatus Enum
- `TODO`
- `IN_PROGRESS`
- `COMPLETED`
- `CANCELLED`

### TaskPriority Enum
- `LOW`
- `MEDIUM`
- `HIGH`
- `URGENT`

## Rate Limiting
Currently, there is no rate limiting implemented. (To be added in future versions)

## Versioning
API Version: 1.0.0

Future versions may use URL versioning: `/api/v2/tasks`
EOF

echo ""
echo "✅ All files created successfully!"
echo ""
echo "📂 Created files:"
echo "  - .gitignore"
echo "  - LICENSE"
echo "  - README.md"
echo "  - CONTRIBUTING.md"
echo "  - CHANGELOG.md"
echo "  - API_DOCUMENTATION.md"
echo ""
echo "📝 Next steps:"
echo "  1. Review and customize the files (especially README.md author section)"
echo "  2. Initialize git repository: git init"
echo "  3. Add files: git add ."
echo "  4. Commit: git commit -m 'Initial commit'"
echo "  5. Create GitHub repository"
echo "  6. Push: git remote add origin <your-repo-url>"
echo "  7. Push: git push -u origin main"
echo ""
echo "🎉 Done!"