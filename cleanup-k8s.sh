#!/bin/bash

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${YELLOW}Cleaning up Kubernetes resources...${NC}"
echo ""

# Delete all resources in the namespace
kubectl delete namespace user-management

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ All resources deleted${NC}"
else
    echo -e "${RED}✗ Cleanup failed${NC}"
    exit 1
fi

echo ""
echo -e "${GREEN}Cleanup complete!${NC}"
