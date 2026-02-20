# User Management CRUD Application

A full-stack CRUD application for managing users, built with React, FastAPI, and MongoDB. Three deployment methods supported: Local Development, Docker Compose, and Kubernetes.

**[View Architecture](#architecture)** | **[Choose Your Setup](#running-the-application)** | **[Features](#features)**

## Running the Application

Choose one of three ways to run this application:

### 🏃 Option 1: Local Development (Fastest for Development)
Run frontend and backend directly on your machine.

**Best for:** Active development, debugging, quick testing

```bash
# Backend
cd api && ./start.sh

# Frontend (in new terminal)
cd Frontend && npm run dev
```

📖 **Full Guide:** [LOCAL_DEVELOPMENT.md](LOCAL_DEVELOPMENT.md)

---

### 🐳 Option 2: Docker Compose (Isolated Containers)
All 3 services (MongoDB, Backend, Frontend) in Docker containers.

**Best for:** Testing production setup locally, sharing with team

```bash
docker-compose up --build
```

📖 **Full Guide:** [DOCKER.md](DOCKER.md)

---

### ☸️ Option 3: Kubernetes/Minikube (Production-like)
Deploy to Kubernetes with proper orchestration and scaling.

**Best for:** Learning Kubernetes, production-like environment on macOS M3 Pro

```bash
minikube start --driver=docker --cpus=2 --memory=4096
./build-images.sh
./deploy-k8s.sh
```

📖 **Full Guide:** [KUBERNETES.md](KUBERNETES.md)

---

## Comparison Table

| Feature | Local Dev | Docker Compose | Kubernetes |
|---------|-----------|-----------------|------------|
| Setup Time | ~5 min | ~2 min | ~10 min |
| Complexity | Low | Medium | High |
| Production-Ready | ❌ | ✅ | ✅✅ |
| Scaling | ❌ | Limited | ✅ |
| Debugging | ✅✅ | ✅ | Medium |
| Resource Usage | Low | Medium | High |
| Best For | Development | Testing | Production |

---
- ✅ Create new users
- ✅ Update existing users
- ✅ Delete users
- ✅ Real-time grid updates without page reload
- ✅ Form validation
- ✅ Error handling
- ✅ RESTful API design
- ✅ MongoDB integration
- ✅ CORS enabled

## Technology Stack

### Frontend
- **React 18** - UI library
- **Vite** - Build tool and dev server
- **CSS3** - Styling

### Backend
- **FastAPI** - Modern Python web framework
- **Motor** - Async MongoDB driver
- **Pydantic** - Data validation
- **Uvicorn** - ASGI server

### Database
- **MongoDB** - NoSQL database

## Prerequisites

Before running this application, make sure you have:

- **Node.js** (v18 or higher)
- **Python** (v3.8 or higher)
- **MongoDB** (running locally or connection string)

## Installation & Setup

### 1. Clone the repository

```bash
git clone <repository-url>
cd MongoFASTAPIDockerKube
```

### 2. Setup Backend (API)

#### Quick Setup (Recommended)
```bash
cd api

# Run setup script (creates venv, installs packages, creates .env)
./setup.sh
```

#### Or use the all-in-one start script
```bash
cd api

# This will setup and start the server in one command
./start.sh
```

#### Manual Setup (Alternative)
```bash
cd api

# Create and activate virtual environment
python3 -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Create .env file
cp .env.example .env

# Edit .env file with your MongoDB connection string if needed
# MONGODB_URL=mongodb://localhost:27017
# DATABASE_NAME=user_management
```

### 3. Setup Frontend

```bash
cd ../Frontend

# Install dependencies
npm install
```

### 4. Start MongoDB

Make sure MongoDB is running on your system:

```bash
# macOS (if installed via Homebrew)
brew services start mongodb-community

# Linux
sudo systemctl start mongod

# Windows
# Start MongoDB service from Services or run mongod.exe
```

## Running the Application

There are three ways to run the application:

### Option 1: Kubernetes with Minikube (Recommended for Production-like Environment)

**Prerequisites:** Minikube, kubectl, and Docker installed

```bash
# Start Minikube
minikube start --cpus=4 --memory=4096

# Build Docker images for Minikube
./build-images.sh

# Deploy to Kubernetes
./deploy-k8s.sh

# Access the application
minikube service frontend-service -n user-management
```

📖 See [KUBERNETES.md](KUBERNETES.md) for detailed Kubernetes deployment guide.

---

### Option 2: Using Docker Compose (Quick Local Testing)

**Prerequisites:** Docker and Docker Compose installed

```bash
# Start all services (MongoDB, Backend, Frontend)
docker-compose up --build

# Or run in detached mode
docker-compose up -d

# Stop all services
docker-compose down
```

Access the application:
- Frontend: http://localhost:3000
- Backend API: http://localhost:8000
- API Docs: http://localhost:8000/docs

📖 See [DOCKER.md](DOCKER.md) for detailed Docker instructions.

---

### Option 3: Local Development

#### Start Backend

#### Using the startup script (Recommended)
```bash
cd api
./start.sh
```

The startup script automatically handles virtual environment activation and runs the server.

#### Manual start
```bash
cd api
source venv/bin/activate  # Activate virtual environment
python main.py
```

The API will be available at `http://localhost:8000`

API Documentation:
- Swagger UI: http://localhost:8000/docs
- ReDoc: http://localhost:8000/redoc

#### Start Frontend

In a new terminal:

```bash
cd Frontend
npm run dev
```

The application will open at `http://localhost:3000`

## API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/users` | Get all users |
| POST | `/api/users` | Create a new user |
| PUT | `/api/users/{id}` | Update a user |
| DELETE | `/api/users/{id}` | Delete a user |

## Usage

1. **Add a User**: Fill in the First Name and Last Name fields and click "Save"
2. **Update a User**: Click on a row in the table to populate the form, edit the fields, and click "Save"
3. **Delete a User**: Click the ❌ button in the user's row
4. **Cancel Selection**: Click "Cancel" to clear the form and deselect

## Project Requirements

This application was built according to the specifications in [prd.md](prd.md):

- Clean CRUD architecture
- RESTful API design
- Dynamic UI updates using React state
- No full page reloads
- Proper error handling
- Input validation
- CORS enabled
- Asynchronous database access

## Development

### Backend Development

The API uses:
- **FastAPI** for the web framework
- **Motor** for async MongoDB operations
- **Pydantic** for data validation
- Auto-generated API documentation

### Frontend Development

The frontend uses:
- **React Hooks** (useState, useEffect) for state management
- **Fetch API** for HTTP requests
- **CSS** for styling with responsive design

## Validation Rules

- First name and last name are required
- Maximum 50 characters for each field
- Whitespace is trimmed before submission
- Empty strings are not allowed

## Error Handling

- 400/422 for validation errors
- 404 if user not found
- 500 for server errors
- Frontend displays error messages to the user

## License

MIT

## Contributing

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.
