# Docker Deployment Guide

## 🐳 Docker Setup

This application is fully containerized with three services:
- **MongoDB** - Database with authentication
- **Backend** - FastAPI application
- **Frontend** - React application with Nginx

## Prerequisites

- Docker installed (version 20.10+)
- Docker Compose installed (version 2.0+)

Check your installation:
```bash
docker --version
docker-compose --version
```

## Quick Start

### 1. Build and Start All Containers

From the project root directory:

```bash
docker-compose up --build
```

This will:
- ✅ Create and start MongoDB with authentication
- ✅ Build and start the FastAPI backend
- ✅ Build and start the React frontend
- ✅ Create a Docker network for communication
- ✅ Create a volume for MongoDB data persistence

### 2. Access the Application

Once all containers are running:

- **Frontend:** http://localhost:3000
- **Backend API:** http://localhost:8000
- **API Docs:** http://localhost:8000/docs
- **MongoDB:** localhost:27017 (for database tools)

## Docker Commands

### Start containers (detached mode)
```bash
docker-compose up -d
```

### View logs
```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f mongodb
```

### Stop containers
```bash
docker-compose stop
```

### Stop and remove containers
```bash
docker-compose down
```

### Stop and remove containers + volumes (deletes all data)
```bash
docker-compose down -v
```

### Rebuild containers
```bash
docker-compose up --build
```

### Restart a specific service
```bash
docker-compose restart backend
```

### View running containers
```bash
docker-compose ps
```

## MongoDB Authentication

The Docker setup uses MongoDB with authentication:

- **Username:** admin
- **Password:** admin123
- **Database:** user_management

To change these credentials, edit the `docker-compose.yml` file:
```yaml
environment:
  MONGO_INITDB_ROOT_USERNAME: your_username
  MONGO_INITDB_ROOT_PASSWORD: your_password
```

**Important:** Also update the backend environment variables in `docker-compose.yml`:
```yaml
backend:
  environment:
    MONGODB_USERNAME: your_username
    MONGODB_PASSWORD: your_password
```

## Connecting to MongoDB

### From host machine (using mongosh or MongoDB Compass)
```bash
mongosh "mongodb://admin:admin123@localhost:27017"
```

### From another Docker container
```bash
mongosh "mongodb://admin:admin123@mongodb:27017"
```

## Troubleshooting

### Port already in use
If you get port conflicts:
```bash
# Check what's using the port
lsof -i :3000
lsof -i :8000
lsof -i :27017

# Stop your local services first
# Then run docker-compose again
```

### Container won't start
```bash
# Check logs
docker-compose logs backend

# Rebuild from scratch
docker-compose down -v
docker-compose up --build
```

### MongoDB connection issues
```bash
# Check if MongoDB is healthy
docker-compose ps

# View MongoDB logs
docker-compose logs mongodb

# Restart MongoDB
docker-compose restart mongodb
```

### Clear everything and start fresh
```bash
# Stop and remove all containers, networks, and volumes
docker-compose down -v

# Remove dangling images
docker image prune -f

# Rebuild and start
docker-compose up --build
```

## Development vs Production

### Current Setup (Development)
- All services exposed on localhost
- Hot reload disabled (built for production)
- MongoDB data persisted in Docker volume

### For Production
Consider:
- Use production MongoDB (MongoDB Atlas, etc.)
- Use environment-specific configuration
- Add SSL/TLS certificates
- Use Docker secrets for sensitive data
- Deploy to cloud (AWS, GCP, Azure)
- Use orchestration (Kubernetes, Docker Swarm)

## Docker Compose Services

### mongodb
- Image: `mongo:7`
- Port: 27017
- Volume: `mongodb_data` (persistent storage)
- Health check: Ping test every 10s

### backend
- Built from: `./api/Dockerfile`
- Port: 8000
- Depends on: MongoDB (waits for health check)
- Health check: HTTP GET to root endpoint

### frontend
- Built from: `./Frontend/Dockerfile`
- Port: 3000 (mapped to 80 inside container)
- Uses: Nginx to serve static files
- Depends on: Backend

## File Structure

```
.
├── api/
│   ├── Dockerfile           # Backend container definition
│   ├── .dockerignore        # Files to exclude from build
│   └── ...
├── Frontend/
│   ├── Dockerfile           # Frontend container definition
│   ├── .dockerignore        # Files to exclude from build
│   ├── nginx.conf           # Nginx configuration
│   └── ...
├── docker-compose.yml       # Multi-container orchestration
└── DOCKER.md               # This file
```

## Next Steps

After successfully running with Docker, you may want to:
- Deploy to Kubernetes (see Kubernetes guide)
- Set up CI/CD pipelines
- Configure monitoring and logging
- Implement backup strategies for MongoDB
