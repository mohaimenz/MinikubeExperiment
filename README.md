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

## Features

- ✅ View all users in a table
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
- **CSS3** - Responsive styling

### Backend
- **FastAPI** - Modern Python web framework
- **Motor** - Async MongoDB driver
- **Pydantic** - Data validation
- **Uvicorn** - ASGI server

### Database
- **MongoDB** - NoSQL database (Docker or local)

### DevOps
- **Docker** - Containerization
- **Docker Compose** - Multi-container orchestration
- **Kubernetes** - Container orchestration (Minikube for local)

## Project Structure

```
MongoFASTAPIDockerKube/
├── Frontend/                # React + Vite frontend
│   ├── src/
│   │   ├── App.jsx          # Main component
│   │   ├── App.css          # Styling
│   │   └── main.jsx
│   ├── Dockerfile
│   ├── nginx.conf
│   └── package.json
│
├── api/                     # FastAPI backend
│   ├── main.py              # API endpoints
│   ├── models.py            # Pydantic models
│   ├── database.py          # MongoDB (Motor)
│   ├── config.py            # Environment config
│   ├── requirements.txt
│   ├── Dockerfile
│   ├── start.sh             # Local startup script
│   └── setup.sh             # Environment setup
│
├── k8s/                     # Kubernetes manifests
│   ├── namespace.yaml
│   ├── mongodb-*.yaml
│   ├── backend-*.yaml
│   ├── frontend-*.yaml
│   └── ingress.yaml
│
├── docker-compose.yml       # Docker Compose config
├── build-images.sh          # Build Docker images
├── deploy-k8s.sh            # Deploy to Kubernetes
├── cleanup-k8s.sh           # Cleanup Kubernetes
├── README.md                # This file (overview)
├── LOCAL_DEVELOPMENT.md     # Local dev guide
├── DOCKER.md                # Docker Compose guide
├── KUBERNETES.md            # Kubernetes guide
└── QUICK_REFERENCE.md       # Command reference
```

## Architecture

```
3 Microservices:

┌─────────────────────────────────────┐
│  Frontend (React + Vite)            │
│  - Port 3000 (local) / 80 (docker)  │
│  - User interface                   │
└─────────────────────────────────────┘
           ↓ HTTP API calls
┌─────────────────────────────────────┐
│  Backend (FastAPI)                  │
│  - Port 8000                        │
│  - REST API with CRUD operations    │
└─────────────────────────────────────┘
           ↓ Async queries
┌─────────────────────────────────────┐
│  MongoDB                            │
│  - Port 27017                       │
│  - User data storage                │
└─────────────────────────────────────┘
```

## API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/users` | Get all users |
| POST | `/api/users` | Create a new user |
| PUT | `/api/users/{id}` | Update a user |
| DELETE | `/api/users/{id}` | Delete a user |

## Getting Started Quick Links

1. **First time?** Start with [LOCAL_DEVELOPMENT.md](LOCAL_DEVELOPMENT.md) - easiest setup
2. **Testing locally?** Use [DOCKER.md](DOCKER.md) - simulates production
3. **Learning Kubernetes?** Follow [KUBERNETES.md](KUBERNETES.md) - production-style
4. **Need quick commands?** See [QUICK_REFERENCE.md](QUICK_REFERENCE.md)

## Prerequisites

### For Local Development
- Node.js v18+
- Python 3.8+
- MongoDB (local or Docker)

### For Docker
- Docker
- Docker Compose

### For Kubernetes
- Docker
- Minikube
- kubectl

## Basic Usage

The app is simple:
1. **Add a User**: Fill in first/last name, click "Save"
2. **Update**: Click row to select, edit fields, click "Save"
3. **Delete**: Click "❌" button in the user row
4. **View All**: Table updates in real-time

## Validation

- First name & last name required
- Max 50 characters per field
- Whitespace trimmed
- No empty submissions

## License

MIT

## Support

- 📖 See relevant guide (LOCAL_DEVELOPMENT, DOCKER, or KUBERNETES)
- 🐛 Check QUICK_REFERENCE for troubleshooting
- 💬 Review error messages in browser console (F12)
