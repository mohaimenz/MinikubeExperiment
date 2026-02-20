# Kubernetes Manifests

This directory contains all Kubernetes manifest files for deploying the User Management application to Minikube or any Kubernetes cluster.

## Files

### Core Configuration
- **namespace.yaml** - Creates the `user-management` namespace
- **mongodb-secret.yaml** - Stores MongoDB credentials (username/password)
- **backend-configmap.yaml** - Backend environment configuration

### Storage
- **mongodb-pvc.yaml** - Persistent Volume Claim for MongoDB data (1Gi)

### Deployments
- **mongodb-deployment.yaml** - MongoDB deployment (1 replica) + ClusterIP service
- **backend-deployment.yaml** - FastAPI backend (2 replicas) + ClusterIP service
- **frontend-deployment.yaml** - React frontend (2 replicas) + NodePort service

### Network (Optional)
- **ingress.yaml** - Ingress configuration for custom domain access

## Quick Deploy

From the project root:

```bash
# Build images
./build-images.sh

# Deploy everything
./deploy-k8s.sh

# Access the app
minikube service frontend-service -n user-management
```

## Manual Deploy Order

```bash
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/mongodb-secret.yaml
kubectl apply -f k8s/backend-configmap.yaml
kubectl apply -f k8s/mongodb-pvc.yaml
kubectl apply -f k8s/mongodb-deployment.yaml
kubectl apply -f k8s/backend-deployment.yaml
kubectl apply -f k8s/frontend-deployment.yaml
```

## Configuration

### MongoDB Credentials
Edit `mongodb-secret.yaml` to change username/password:
```yaml
stringData:
  mongodb-root-username: admin
  mongodb-root-password: admin123
```

### Backend Config
Edit `backend-configmap.yaml` to change MongoDB connection settings:
```yaml
data:
  MONGODB_HOST: "mongodb-service"
  MONGODB_PORT: "27017"
  DATABASE_NAME: "user_management"
```

### Scaling
Adjust replicas in deployment files:
```yaml
spec:
  replicas: 2  # Change this number
```

## Cleanup

```bash
kubectl delete namespace user-management
```

Or use the cleanup script:
```bash
./cleanup-k8s.sh
```
