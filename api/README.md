# User Management API

FastAPI backend service for the User Management CRUD application.

## Quick Start

```bash
./start.sh
```

This script automatically sets up the virtual environment, installs dependencies, and starts the server.

**Full setup guide:** [LOCAL_DEVELOPMENT.md](../LOCAL_DEVELOPMENT.md#2-backend-setup)

## API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/users` | Get all users |
| POST | `/api/users` | Create a new user |
| PUT | `/api/users/{id}` | Update a user |
| DELETE | `/api/users/{id}` | Delete a user |

## Documentation

- **Swagger UI:** http://localhost:8000/docs
- **ReDoc:** http://localhost:8000/redoc

## Files

| File | Purpose |
|------|---------|
| `main.py` | FastAPI app & endpoints |
| `models.py` | Pydantic data models |
| `database.py` | MongoDB connection (Motor) |
| `config.py` | Environment variables |
| `requirements.txt` | Python dependencies |
| `Dockerfile` | Container image |

## Environment Configuration

Set these in `.env`:

```env
MONGODB_HOST=localhost
MONGODB_PORT=27017
MONGODB_USERNAME=admin
MONGODB_PASSWORD=admin123
DATABASE_NAME=user_management
```

## Deployment Options

- **Local:** [LOCAL_DEVELOPMENT.md](../LOCAL_DEVELOPMENT.md)
- **Docker:** [DOCKER.md](../DOCKER.md)
- **Kubernetes:** [KUBERNETES.md](../KUBERNETES.md)

See [README.md](../README.md) for project overview.
