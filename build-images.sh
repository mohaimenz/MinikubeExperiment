#!/bin/bash

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  Building Docker Images for Minikube  ${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Check if minikube is running
if ! minikube status &> /dev/null; then
    echo -e "${RED}Error: Minikube is not running${NC}"
    echo -e "${YELLOW}Start minikube with: minikube start${NC}"
    exit 1
fi

# Set Docker environment to use Minikube's Docker daemon
echo -e "${YELLOW}Setting Docker environment to Minikube...${NC}"
eval $(minikube docker-env)
echo -e "${GREEN}✓ Docker environment configured${NC}"
echo ""

# Build Backend Image
echo -e "${YELLOW}Building Backend Image...${NC}"
docker build -t user-management-backend:latest ./api
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Backend image built successfully${NC}"
else
    echo -e "${RED}✗ Backend image build failed${NC}"
    exit 1
fi
echo ""

# Build Frontend Image
echo -e "${YELLOW}Building Frontend Image...${NC}"
docker build -t user-management-frontend:latest \
    --build-arg VITE_API_URL=http://localhost:8000 \
    ./Frontend
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Frontend image built successfully${NC}"
else
    echo -e "${RED}✗ Frontend image build failed${NC}"
    exit 1
fi
echo ""

# List images
echo -e "${BLUE}========================================${NC}"
echo -e "${GREEN}Images built successfully!${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""
echo -e "Available images in Minikube:"
docker images | grep user-management
echo ""
echo -e "${GREEN}Ready to deploy to Kubernetes!${NC}"
echo -e "Run: ${YELLOW}./deploy-k8s.sh${NC}"
