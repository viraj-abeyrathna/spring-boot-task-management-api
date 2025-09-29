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
- GitHub: [@viraj-abeyrathna](https://github.com/viraj-abeyrathna)
- LinkedIn: [Viraj Abeyrathna](https://www.linkedin.com/in/viraj-abeyrathna/)

## ⭐ Show Your Support

If this project helped you learn Spring Boot, please give it a ⭐️!

## 📧 Contact

For questions or feedback, please open an issue or reach out via email.

---

**Happy Coding! 🚀**
