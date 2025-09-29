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
