#!/bin/bash

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}Starting User Management API...${NC}"

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    echo -e "${YELLOW}Virtual environment not found. Creating one...${NC}"
    python3 -m venv venv
    echo -e "${GREEN}Virtual environment created successfully!${NC}"
fi

# Activate virtual environment
echo -e "${YELLOW}Activating virtual environment...${NC}"
source venv/bin/activate

# Check if requirements are installed by checking for a marker file
if [ ! -f "venv/.requirements_installed" ]; then
    echo -e "${YELLOW}Installing required packages...${NC}"
    pip install --upgrade pip
    pip install -r requirements.txt
    
    # Create marker file to indicate requirements are installed
    touch venv/.requirements_installed
    echo -e "${GREEN}All packages installed successfully!${NC}"
else
    echo -e "${GREEN}Requirements already installed.${NC}"
fi

# Create .env file if it doesn't exist
if [ ! -f ".env" ]; then
    echo -e "${YELLOW}Creating .env file from template...${NC}"
    cp .env.example .env
    echo -e "${GREEN}.env file created!${NC}"
fi

# Start the FastAPI application
echo -e "${GREEN}Starting FastAPI server on http://localhost:8000${NC}"
echo -e "${YELLOW}API Documentation: http://localhost:8000/docs${NC}"
echo -e "${YELLOW}Press Ctrl+C to stop the server${NC}"
echo ""
python main.py
