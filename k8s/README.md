# Kubernetes Manifests

This directory contains all Kubernetes manifest files for deploying the User Management application.

## Files

| File | Purpose |
|------|---------|
| `namespace.yaml` | Creates the `user-management` namespace |
| `mongodb-secret.yaml` | MongoDB credentials (username/password) |
| `mongodb-configmap.yaml` | MongoDB environment configuration |
| `mongodb-pvc.yaml` | Persistent Volume Claim for MongoDB (1Gi) |
| `mongodb-deployment.yaml` | MongoDB deployment (1 replica) + ClusterIP service |
| `backend-deployment.yaml` | FastAPI backend (2 replicas) + NodePort service |
| `frontend-deployment.yaml` | React frontend (2 replicas) + NodePort service |
| `ingress.yaml` | Ingress configuration (optional) |

## Quick Deploy

From project root:

```bash
# Build images
./build-images.sh

# Deploy all manifests
./deploy-k8s.sh
```

## Manual Deploy

```bash
kubectl apply -f k8s/
```

## Cleanup

```bash
./cleanup-k8s.sh
```

Or manually:

```bash
kubectl delete namespace user-management
```

## Configuration

- MongoDB credentials → `mongodb-secret.yaml`
- Backend/MongoDB connection → `mongodb-configmap.yaml`
- Pod replicas → Deployment files (spec.replicas)

See [KUBERNETES.md](../KUBERNETES.md) for full deployment guide.
