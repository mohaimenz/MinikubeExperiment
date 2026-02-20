# React Frontend

React application with Vite build tool for the User Management interface.

## Quick Start

```bash
npm install
npm run dev
```

Server runs on http://localhost:5173

**Full setup guide:** [LOCAL_DEVELOPMENT.md](../LOCAL_DEVELOPMENT.md#3-frontend-setup)

## Features

- Create, read, update, and delete users
- Real-time API integration
- Responsive UI with dynamic form handling
- Error handling and feedback

## Build & Deployment

```bash
# Development
npm run dev

# Production build
npm run build

# Preview build
npm run preview
```

## Files

| File | Purpose |
|------|---------|
| `src/App.jsx` | Main React component with CRUD logic |
| `src/App.css` | Application styling |
| `vite.config.js` | Vite configuration |
| `Dockerfile` | Multi-stage build: Node → Nginx |
| `nginx.conf` | Nginx configuration for SPA routing |

## API Configuration

The frontend communicates with the backend API via environment variable `VITE_API_URL`. Set during build:

- Local Dev: `http://localhost:8000`
- Docker: `http://backend-service:8000`
- Kubernetes: `http://localhost:8000` (via port-forward)

## Deployment Options

- **Local:** [LOCAL_DEVELOPMENT.md](../LOCAL_DEVELOPMENT.md)
- **Docker:** [DOCKER.md](../DOCKER.md)
- **Kubernetes:** [KUBERNETES.md](../KUBERNETES.md)

See [README.md](../README.md) for project overview.
