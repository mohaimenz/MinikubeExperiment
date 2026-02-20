```markdown
# Product Requirements Document (PRD)

# User Management CRUD Application

## 1. Overview

### 1.1 Purpose
This application is a simple full-stack CRUD system built using:
- **Frontend:** React
- **Backend:** FastAPI (Python)
- **Database:** MongoDB

The application allows users to:
- View all users in a table
- Insert a new user
- Select and update an existing user
- Delete a user

All updates must refresh the grid dynamically without reloading the entire page.

---

## 2. Goals

- Demonstrate clean CRUD architecture.
- Implement RESTful API design.
- Ensure dynamic UI updates using React state.
- Keep implementation simple and minimal.

---

## 3. Functional Requirements

### 3.1 Page Layout

The home page contains:

1. A form section:
   - First Name (text input)
   - Last Name (text input)
   - Save button

2. A table section:
   - Columns:
     - First Name
     - Last Name
     - Delete (❌ button per row)

---

## 4. User Interactions

### 4.1 On Page Load
- The frontend calls `GET /api/users`
- All users are displayed in the table
- The form is empty
- No row is selected

---

### 4.2 Insert New User

Condition:
- No row is selected
- User enters first and last name
- Clicks Save

Behavior:
- Call `POST /api/users`
- Insert new record
- Reload grid via `GET /api/users`
- Clear form fields

---

### 4.3 Select User

Action:
- Click a table row (not the delete button)

Behavior:
- Populate form using row data (no API call)
- Store selected user ID in state

---

### 4.4 Update User

Condition:
- A row is selected
- User edits form fields
- Clicks Save

Behavior:
- Call `PUT /api/users/{id}`
- Update record in database
- Reload grid via `GET /api/users`
- Clear form
- Clear selected state

---

### 4.5 Delete User

Action:
- Click ❌ button in row

Behavior:
- Call `DELETE /api/users/{id}`
- Remove record from database
- Reload grid via `GET /api/users`

---

## 5. API Specification

### Base URL
```

/api

```

---

### 5.1 Get All Users

**Endpoint:**
```

GET /api/users

````

**Response:**
```json
[
  {
    "id": "string",
    "firstName": "string",
    "lastName": "string"
  }
]
````

---

### 5.2 Create User

**Endpoint:**

```
POST /api/users
```

**Request Body:**

```json
{
  "firstName": "string",
  "lastName": "string"
}
```

**Response:**

```json
{
  "id": "string",
  "firstName": "string",
  "lastName": "string"
}
```

---

### 5.3 Update User

**Endpoint:**

```
PUT /api/users/{id}
```

**Request Body:**

```json
{
  "firstName": "string",
  "lastName": "string"
}
```

**Response:**

```json
{
  "id": "string",
  "firstName": "string",
  "lastName": "string"
}
```

---

### 5.4 Delete User

**Endpoint:**

```
DELETE /api/users/{id}
```

**Response:**

```json
{
  "message": "User deleted successfully"
}
```

---

## 6. Database Design

### Collection: `users`

### Document Structure

```json
{
  "_id": ObjectId,
  "firstName": "string",
  "lastName": "string",
  "createdAt": "datetime",
  "updatedAt": "datetime"
}
```

---

## 7. Frontend State Requirements

The React application must manage:

* `users` → Array of user objects
* `firstName` → String
* `lastName` → String
* `selectedUserId` → String or null

---

## 8. Validation Rules

* firstName is required
* lastName is required
* Maximum 50 characters
* Trim whitespace before submission
* Prevent empty string submission

---

## 9. Non-Functional Requirements

* No full page reloads
* API responses < 500ms (local)
* Proper error handling
* CORS enabled
* Asynchronous database access
* Clean REST architecture

---

## 10. Error Handling

* 400 / 422 for validation errors
* 404 if user not found
* 500 for server errors
* Frontend displays simple error message

---

## 11. Success Criteria

* Users load correctly on page open
* Insert works
* Update works
* Delete works
* Grid reloads dynamically
* No console errors
* No full page refresh