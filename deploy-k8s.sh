#!/bin/bash

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  Deploying to Kubernetes (Minikube)   ${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Check if minikube is running
if ! minikube status &> /dev/null; then
    echo -e "${RED}Error: Minikube is not running${NC}"
    echo -e "${YELLOW}Start minikube with: minikube start${NC}"
    exit 1
fi

# Apply Kubernetes manifests
echo -e "${YELLOW}Step 1: Creating namespace...${NC}"
kubectl apply -f k8s/namespace.yaml
echo -e "${GREEN}✓ Namespace created${NC}"
echo ""

echo -e "${YELLOW}Step 2: Creating secrets...${NC}"
kubectl apply -f k8s/mongodb-secret.yaml
echo -e "${GREEN}✓ Secrets created${NC}"
echo ""

echo -e "${YELLOW}Step 3: Creating configmaps...${NC}"
kubectl apply -f k8s/mongodb-configmap.yaml
echo -e "${GREEN}✓ ConfigMaps created${NC}"
echo ""

echo -e "${YELLOW}Step 4: Creating persistent volume claim...${NC}"
kubectl apply -f k8s/mongodb-pvc.yaml
echo -e "${GREEN}✓ PVC created${NC}"
echo ""

echo -e "${YELLOW}Step 5: Deploying MongoDB...${NC}"
kubectl apply -f k8s/mongodb-deployment.yaml
echo -e "${GREEN}✓ MongoDB deployed${NC}"
echo ""

echo -e "${YELLOW}Step 6: Waiting for MongoDB to be ready...${NC}"
kubectl wait --for=condition=ready pod -l app=mongodb -n user-management --timeout=120s
echo -e "${GREEN}✓ MongoDB is ready${NC}"
echo ""

echo -e "${YELLOW}Step 7: Deploying Backend...${NC}"
kubectl apply -f k8s/backend-deployment.yaml
echo -e "${GREEN}✓ Backend deployed${NC}"
echo ""

echo -e "${YELLOW}Step 8: Waiting for Backend to be ready...${NC}"
kubectl wait --for=condition=ready pod -l app=backend -n user-management --timeout=120s
echo -e "${GREEN}✓ Backend is ready${NC}"
echo ""

echo -e "${YELLOW}Step 9: Deploying Frontend...${NC}"
kubectl apply -f k8s/frontend-deployment.yaml
echo -e "${GREEN}✓ Frontend deployed${NC}"
echo ""

echo -e "${YELLOW}Step 10: Waiting for Frontend to be ready...${NC}"
kubectl wait --for=condition=ready pod -l app=frontend -n user-management --timeout=120s
echo -e "${GREEN}✓ Frontend is ready${NC}"
echo ""

# Show deployment status
echo -e "${BLUE}========================================${NC}"
echo -e "${GREEN}Deployment Complete!${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""
echo -e "Deployment Status:"
kubectl get all -n user-management
echo ""

# Get the frontend URL
echo -e "${YELLOW}Getting application URL...${NC}"
FRONTEND_URL=$(minikube service frontend-service -n user-management --url)
echo -e "${GREEN}Frontend URL: ${FRONTEND_URL}${NC}"
echo ""

echo -e "${YELLOW}To access the application, run:${NC}"
echo -e "${BLUE}minikube service frontend-service -n user-management${NC}"
echo ""
echo -e "${YELLOW}To view logs:${NC}"
echo -e "kubectl logs -f deployment/backend -n user-management"
echo -e "kubectl logs -f deployment/frontend -n user-management"
echo -e "kubectl logs -f deployment/mongodb -n user-management"
