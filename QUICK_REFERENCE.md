# Quick Reference Guide

Quick lookup for common commands across all three deployment methods.

## 🏃 Local Development

```bash
# Backend startup
cd api && ./start.sh

# Frontend startup (new terminal)
cd Frontend && npm run dev

# Backend manual startup
source api/venv/bin/activate && python api/main.py

# Stop services
Ctrl+C
```

**Access:** http://localhost:5173 (Frontend) | http://localhost:8000 (API)

---

## 🐳 Docker Compose

```bash
# Start all services
docker-compose up --build

# Start in background
docker-compose up -d

# Stop all services
docker-compose down

# Stop and remove volumes
docker-compose down -v

# View logs
docker-compose logs -f

# View specific service logs
docker-compose logs -f backend

# Rebuild specific service
docker-compose build frontend
```

**Access:** http://localhost:3000

---

## ☸️ Kubernetes / Minikube

### Startup
```bash
# Start minikube
minikube start --driver=docker --cpus=2 --memory=4096

# Build images
./build-images.sh

# Deploy to Kubernetes
./deploy-k8s.sh
./deploy-k8s.sh
minikube service frontend-service -n user-management
```

## 📝 Common Commands

### Minikube
```bash
# Start
minikube start --cpus=4 --memory=4096

# Stop
minikube stop

# Delete
minikube delete

# Dashboard
minikube dashboard

# Service URL
minikube service frontend-service -n user-management --url
```

### Kubernetes
```bash
# View all resources
kubectl get all -n user-management

# View pods
kubectl get pods -n user-management

# View logs
kubectl logs -f deployment/backend -n user-management
kubectl logs -f deployment/frontend -n user-management
kubectl logs -f deployment/mongodb -n user-management

# Describe pod
kubectl describe pod <pod-name> -n user-management

# Scale deployment
kubectl scale deployment backend --replicas=3 -n user-management

# Delete all resources
kubectl delete namespace user-management
```

### Docker
```bash
# Start services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose stop

# Remove everything
docker-compose down -v

# Rebuild
docker-compose up --build
```

### Docker Images (for Minikube)
```bash
# Set environment
eval $(minikube docker-env)

# Build backend
docker build -t user-management-backend:latest ./api

# Build frontend
docker build -t user-management-frontend:latest ./Frontend

# List images
docker images | grep user-management
```

## 🔧 Configuration

### MongoDB Credentials
**Local:** No authentication needed  
**Docker/K8s:** `admin` / `admin123`

Change in:
- Docker: `docker-compose.yml`
- K8s: `k8s/mongodb-secret.yaml`

### Environment Variables

**Local Backend (.env)**
```env
MONGODB_HOST=localhost
MONGODB_PORT=27017
# MONGODB_USERNAME=admin
# MONGODB_PASSWORD=admin123
DATABASE_NAME=user_management
```

**Docker Backend**
Set in `docker-compose.yml` under backend service

**K8s Backend**
Set in `k8s/backend-configmap.yaml` and `k8s/mongodb-secret.yaml`

## 🐛 Troubleshooting

### Minikube Issues
```bash
# Restart Minikube
minikube stop
minikube delete
minikube start --cpus=4 --memory=4096

# Check status
minikube status

# View dashboard
minikube dashboard
```

### Pod Not Starting
```bash
# Check pod status
kubectl get pods -n user-management

# Describe pod
kubectl describe pod <pod-name> -n user-management

# View logs
kubectl logs <pod-name> -n user-management
```

### Image Not Found
```bash
# Make sure you're using Minikube's Docker
eval $(minikube docker-env)

# Rebuild images
./build-images.sh

# Check images
docker images | grep user-management
```

### Port Already in Use
```bash
# Find process using port
lsof -i :3000
lsof -i :8000
lsof -i :27017

# Kill process
kill -9 <PID>
```

### MongoDB Connection Failed
```bash
# K8s: Check MongoDB pod
kubectl get pods -l app=mongodb -n user-management
kubectl logs deployment/mongodb -n user-management

# Docker: Check MongoDB container
docker-compose logs mongodb
```

## 📊 Monitoring

### Kubernetes Resources
```bash
# Resource usage
kubectl top nodes
kubectl top pods -n user-management

# Events
kubectl get events -n user-management --sort-by='.lastTimestamp'

# Dashboard
minikube dashboard
```

### Docker Resources
```bash
# Container stats
docker stats

# System info
docker system df
```

## 🔄 Update Deployment

### Kubernetes
```bash
# After code changes, rebuild images
./build-images.sh

# Restart deployments
kubectl rollout restart deployment/backend -n user-management
kubectl rollout restart deployment/frontend -n user-management

# Or redeploy everything
./cleanup-k8s.sh
./deploy-k8s.sh
```

### Docker
```bash
# Rebuild and restart
docker-compose up --build
```

## 📱 Access Points

### Local Development
- Frontend: http://localhost:3000
- Backend: http://localhost:8000
- API Docs: http://localhost:8000/docs

### Docker Compose
- Frontend: http://localhost:3000
- Backend: http://localhost:8000
- API Docs: http://localhost:8000/docs

### Kubernetes (Minikube)
```bash
# Get URL
minikube service frontend-service -n user-management --url

# Or open in browser
minikube service frontend-service -n user-management
```

## 📚 Documentation

- [README.md](README.md) - Main documentation
- [DOCKER.md](DOCKER.md) - Docker deployment
- [KUBERNETES.md](KUBERNETES.md) - Kubernetes deployment
- [api/README.md](api/README.md) - Backend API
- [Frontend/README.md](Frontend/README.md) - Frontend app
- [k8s/README.md](k8s/README.md) - Kubernetes manifests
