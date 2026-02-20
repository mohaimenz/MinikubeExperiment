# User Management API

FastAPI backend for User Management CRUD application.

## Quick Start (Recommended)

The easiest way to run the API is using the provided startup script:

```bash
./start.sh
```

This script will automatically:
- Create a virtual environment (if it doesn't exist)
- Activate the virtual environment
- Install all required packages (on first run)
- Create a `.env` file from template
- Start the FastAPI server

## Manual Setup

If you prefer to set up manually:

1. Run the setup script:
```bash
./setup.sh
```

2. Make sure MongoDB is running on `mongodb://localhost:27017`

3. Start the server:
```bash
source venv/bin/activate
python main.py
```

## Alternative: Traditional Setup

1. Create and activate virtual environment:
```bash
python3 -m venv venv
source venv/bin/activate
```

2. Install dependencies:
```bash
pip install -r requirements.txt
```

3. Create a `.env` file (copy from `.env.example`):
```bash
cp .env.example .env
```

4. Configure MongoDB connection in `.env`:
```env
# For local MongoDB without authentication:
MONGODB_HOST=localhost
MONGODB_PORT=27017
DATMongoDB Configuration

The application supports two ways to configure MongoDB connection:

### Option 1: Individual Settings (Recommended)
```env
MONGODB_HOST=localhost
MONGODB_PORT=27017
MONGODB_USERNAME=admin          # Optional: omit for no auth
MONGODB_PASSWORD=admin123       # Optional: omit for no auth
DATABASE_NAME=user_management
```

### Option 2: Full Connection String
```env
MONGODB_URL=mongodb://username:password@localhost:27017
DATABASE_NAME=user_management
```

**Note:** For local development without authentication, simply omit `MONGODB_USERNAME` and `MONGODB_PASSWORD`.

## ABASE_NAME=user_management

# For MongoDB with authentication (recommended for production):
MONGODB_USERNAME=admin
MONGODB_PASSWORD=your_secure_password
```

5. Run the application:
```bash
python main.py
```

## API Endpoints

- `GET /api/users` - Get all users
- `POST /api/users` - Create a new user
- `PUT /api/users/{id}` - Update a user
- `DELETE /api/users/{id}` - Delete a user

## API Documentation

Once running, visit:
- Swagger UI: http://localhost:8000/docs
- ReDoc: http://localhost:8000/redoc
