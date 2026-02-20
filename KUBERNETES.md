# Kubernetes Deployment Guide for Minikube

## 🚀 Deploying to Minikube on macOS (M3 Pro)

This guide explains how to build Docker images and deploy the User Management application to Minikube (local Kubernetes cluster).

## Prerequisites

1. **Minikube** installed
   ```bash
   minikube version
   ```

2. **kubectl** installed
   ```bash
   kubectl version --client
   ```

3. **Docker Desktop** running

## Quick Start (Recommended)

### 1. Start Minikube

```bash
minikube start --driver=docker --cpus=2 --memory=4096
```

### 2. Build Docker Images

```bash
./build-images.sh
```

This script will:
- Configure Docker to use Minikube's Docker daemon
- Build the backend image: `user-management-backend:latest`
- Build the frontend image: `user-management-frontend:latest` (with `VITE_API_URL=http://localhost:8000`)

### 3. Deploy to Kubernetes

```bash
./deploy-k8s.sh
```

This script will:
- Create the namespace (`user-management`)
- Deploy MongoDB with persistent storage (1 replica)
- Deploy the FastAPI backend (2 replicas)
- Deploy the React frontend (2 replicas)
- Create all necessary services
- Wait for all pods to be ready

### 4. Verify Deployment

```bash
kubectl get pods -n user-management
kubectl get svc -n user-management
```

All pods should show `1/1 Running`.

### 5. Access the Application

Open **three separate terminals**:

**Terminal 1 - Frontend Port Forward:**
```bash
kubectl port-forward -n user-management svc/frontend-service 3000:80
```

**Terminal 2 - Backend Port Forward:**
```bash
kubectl port-forward -n user-management svc/backend-service 8000:8000
```

**Terminal 3 - Open Browser:**
```bash
open http://localhost:3000
```

The app should now load and be fully functional. Try creating a user!

## How It Works

### Architecture on Minikube

```
Your Machine (macOS)
├── Terminal 1: kubectl port-forward frontend (localhost:3000 → pod:80)
├── Terminal 2: kubectl port-forward backend  (localhost:8000 → pod:8000)
└── Browser: http://localhost:3000

Minikube Cluster
├── MongoDB (port 27017)
├── Backend FastAPI (port 8000)
└── Frontend React/Nginx (port 80)
```

### Why Port-Forward?

On macOS with Docker driver, Minikube's NodePort IPs are not directly accessible. Port-forward creates a local tunnel instead. This is fine for development.

## Kubernetes Resources

### Services

| Service | Type | Internal Port | External Access | Purpose |
|---------|------|---------------|-----------------|---------|
| frontend-service | NodePort | 80 → 30000 | `localhost:3000` (via port-forward) | React frontend |
| backend-service | NodePort | 8000 → 30001 | `localhost:8000` (via port-forward) | FastAPI backend |
| mongodb-service | ClusterIP | 27017 | Internal only | MongoDB database |

### Deployments

| Deployment | Replicas | Image | Port |
|------------|----------|-------|------|
| frontend | 2 | user-management-frontend:latest | 80 |
| backend | 2 | user-management-backend:latest | 8000 |
| mongodb | 1 | mongo:7 | 27017 |

### Kubernetes Manifests

```
k8s/
├── namespace.yaml              # Creates user-management namespace
├── mongodb-secret.yaml         # Admin credentials (base64 encoded)
├── mongodb-configmap.yaml      # Connection settings
├── mongodb-pvc.yaml            # Persistent storage (1Gi)
├── mongodb-deployment.yaml     # MongoDB with service
├── backend-deployment.yaml     # FastAPI with service
├── frontend-deployment.yaml    # React/Nginx with service
└── ingress.yaml                # (Optional) for production
```

## Useful Commands

### View Resources

```bash
# All resources in namespace
kubectl get all -n user-management

# View pods
kubectl get pods -n user-management

# View services
kubectl get svc -n user-management

# View deployments
kubectl get deployments -n user-management
```

### View Logs

```bash
# Backend logs (last 50 lines)
kubectl logs -f deployment/backend -n user-management --tail=50

# Frontend logs (last 50 lines)
kubectl logs -f deployment/frontend -n user-management --tail=50

# MongoDB logs (last 50 lines)
kubectl logs -f deployment/mongodb -n user-management --tail=50
```

### Describe Resources

```bash
# Describe a pod to see events and status
kubectl describe pod <pod-name> -n user-management

# Check service endpoints
kubectl describe svc backend-service -n user-management
```

### Port Forwarding

```bash
# Frontend (port 3000)
kubectl port-forward -n user-management svc/frontend-service 3000:80

# Backend (port 8000)
kubectl port-forward -n user-management svc/backend-service 8000:8000

# MongoDB (port 27017) - for debugging
kubectl port-forward -n user-management svc/mongodb-service 27017:27017
```

### Scale Deployments

```bash
# Scale backend replicas
kubectl scale deployment backend --replicas=3 -n user-management

# Scale frontend replicas
kubectl scale deployment frontend --replicas=3 -n user-management

# Note: Adjust based on available memory in Minikube
```

### Access MongoDB Shell

```bash
# Port-forward MongoDB
kubectl port-forward -n user-management svc/mongodb-service 27017:27017 &

# Connect with mongosh (in another terminal)
mongosh mongodb://admin:admin123@localhost:27017
```

## Cleanup and Restart

### Stop the Application

```bash
# Stop port-forward in each terminal (Ctrl+C)

# Keep Minikube running to preserve state
minikube status
```

### Clean Everything Up

```bash
# Delete all Kubernetes resources
./cleanup-k8s.sh

# Stop Minikube
minikube stop

# Delete Minikube cluster entirely (frees disk space)
minikube delete
```

### Fresh Start After Cleanup

```bash
minikube start --driver=docker --cpus=2 --memory=4096
./build-images.sh
./deploy-k8s.sh
# Then set up port-forwards in three terminals
```

## Troubleshooting

### Pods Not Starting

```bash
# Check pod status
kubectl get pods -n user-management

# Describe problematic pod (shows errors/events)
kubectl describe pod <pod-name> -n user-management

# View pod logs
kubectl logs <pod-name> -n user-management
```

### "Could not connect to server" Error in Frontend

**Problem:** Frontend can't reach the backend API.

**Solution:** Make sure you have the backend port-forward running:
```bash
# Terminal dedicated to backend port-forward
kubectl port-forward -n user-management svc/backend-service 8000:8000
```

And the frontend was built with the correct API URL:
```bash
# Verify build-images.sh uses VITE_API_URL=http://localhost:8000
grep VITE_API_URL build-images.sh
```

### Port Already in Use

```bash
# If port 3000 or 8000 is already in use, use different portable-forward ports:
kubectl port-forward -n user-management svc/frontend-service 4000:80   # Use 4000 instead of 3000
kubectl port-forward -n user-management svc/backend-service 8001:8000  # Use 8001 instead of 8000

# Access at http://localhost:4000
```

### MongoDB Connection Issues

```bash
# Check MongoDB pod is running
kubectl get pods -l app=mongodb -n user-management

# View MongoDB logs
kubectl logs deployment/mongodb -n user-management

# Test connection from backend pod
kubectl exec -it deployment/backend -n user-management -- \
  python -c "import pymongo; print(pymongo.MongoClient('mongodb://admin:admin123@mongodb-service:27017').admin.command('ping'))"
```

### Images Not Found Error

**Problem:** `ErrImageNeverPull` or image not found.

**Solution:** Make sure you built images in Minikube's Docker environment:
```bash
eval $(minikube docker-env)
./build-images.sh
```

Verify images exist:
```bash
docker images | grep user-management
```

### Rebuild Due to Code Changes

```bash
# 1. Update code
# 2. Rebuild images
./build-images.sh

# 3. Force pods to restart and pull new images
kubectl rollout restart deployment/frontend -n user-management
kubectl rollout restart deployment/backend -n user-management

# 4. Wait for restart
kubectl rollout status deployment/frontend -n user-management
kubectl rollout status deployment/backend -n user-management
```

## Environment Configuration

### MongoDB Credentials

Stored in `k8s/mongodb-secret.yaml` (base64 encoded):
- **Username:** `admin`
- **Password:** `admin123`

To change:
```bash
# Encode new password
echo -n "newpassword" | base64

# Update k8s/mongodb-secret.yaml
# Redeploy: kubectl apply -f k8s/mongodb-secret.yaml
```

### Backend Configuration

In `k8s/mongodb-configmap.yaml`:
```yaml
data:
  MONGODB_HOST: "mongodb-service"
  MONGODB_PORT: "27017"
  DATABASE_NAME: "user_management"
```

### Frontend API URL

In `build-images.sh`:
```bash
--build-arg VITE_API_URL=http://localhost:8000
```

This is automatically used when frontend is built.

## Next Steps

### Local Development
- Modify code in `api/`, `Frontend/src/`
- Run `./build-images.sh` to rebuild
- Restart pods: `kubectl rollout restart deployment/<name> -n user-management`
- Check logs with `kubectl logs -f` to verify changes

### Production Deployment
1. Use managed Kubernetes (EKS, GKE, AKS) instead of Minikube
2. Use managed MongoDB (MongoDB Atlas) instead of self-hosted
3. Implement proper secrets management (Vault, Sealed Secrets, Secrets Manager)
4. Add SSL/TLS certificates and HTTPS
5. Set up Ingress with load balancer for custom domains
6. Implement monitoring and logging (Prometheus, Grafana, ELK)
7. Add database backup strategies
8. Use private container registry (ECR, GCR, ACR)
9. Implement CI/CD pipeline (GitHub Actions, GitLab CI, Jenkins)
10. Set up auto-scaling (HPA - Horizontal Pod Autoscaler)

### See Also
- [DOCKER.md](DOCKER.md) - Docker Compose setup (easier for local development)
- [README.md](README.md) - Project overview
- [QUICK_REFERENCE.md](QUICK_REFERENCE.md) - Quick command reference
