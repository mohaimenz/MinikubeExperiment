# Local Development Setup

Run the application directly on your machine without Docker. **Best for active development and debugging.**

## Prerequisites

- **Node.js** v18+ (`node --version`)
- **Python** 3.8+ (`python3 --version`)
- **MongoDB** (local or running separately)

## 1. MongoDB Setup

### Option A: Local MongoDB (Recommended for Dev)

**macOS (Homebrew):**
```bash
brew install mongodb-community
brew services start mongodb-community
```

**Linux (Ubuntu/Debian):**
```bash
sudo apt-get install -y mongodb
sudo systemctl start mongodb
```

**Windows:**
- Download from [mongodb.com](https://www.mongodb.com/try/download/community)
- Install and start MongoDB service

**Verify MongoDB is running:**
```bash
mongosh  # Should open MongoDB shell
```

### Option B: MongoDB in Docker

If you don't want to install MongoDB locally:

```bash
docker run -d \
  --name mongo \
  -p 27017:27017 \
  -e MONGO_INITDB_ROOT_USERNAME=admin \
  -e MONGO_INITDB_ROOT_PASSWORD=admin123 \
  mongo:7
```

## 2. Backend Setup

### Navigate to API folder
```bash
cd api
```

### Option A: Quick Start (Recommended)

```bash
./start.sh
```

This script automatically:
- Creates Python virtual environment
- Installs dependencies
- Sets up environment variables
- Starts the server

### Option B: Manual Setup

**Create virtual environment:**
```bash
python3 -m venv venv
source venv/bin/activate  # macOS/Linux
# OR
venv\Scripts\activate     # Windows
```

**Install dependencies:**
```bash
pip install -r requirements.txt
```

**Create environment file:**
```bash
cp .env.example .env
```

**Verify/Edit .env file:**
```
MONGODB_HOST=localhost
MONGODB_PORT=27017
MONGODB_USERNAME=admin
MONGODB_PASSWORD=admin123
DATABASE_NAME=user_management
```

**Start the server:**
```bash
python main.py
```

### Backend Running ✅

You should see:
```
✓ Connected to MongoDB at mongodb://admin:****@localhost:27017
✓ Using database: user_management
INFO:     Uvicorn running on http://0.0.0.0:8000
```

**Test it:**
- API: http://localhost:8000/
- Swagger Docs: http://localhost:8000/docs
- ReDoc: http://localhost:8000/redoc

**Endpoints to test:**
```bash
curl http://localhost:8000/api/users
```

## 3. Frontend Setup

### In a new terminal, navigate to Frontend folder
```bash
cd Frontend
```

### Install dependencies
```bash
npm install
```

### Start development server
```bash
npm run dev
```

### Frontend Running ✅

You should see:
```
  VITE v5.x.x  ready in 123 ms

  ➜  Local:   http://localhost:5173/
```

**Open in browser:**
```bash
open http://localhost:5173
```

Or manually visit: http://localhost:5173

## 4. Test the Full Application

The app should now be fully functional:

1. **Create a user**: Enter first and last name, click save
2. **View users**: Should appear in table
3. **Update user**: Click row, edit, save
4. **Delete user**: Click ❌ button

You should see real-time updates with no page refresh!

## File Structure

```
api/
├── main.py           # FastAPI app & endpoints
├── models.py         # Pydantic models
├── database.py       # MongoDB connection (Motor)
├── config.py         # Environment variables
├── requirements.txt  # Python packages
├── start.sh          # Startup script
├── setup.sh          # Setup script
└── venv/             # Virtual environment (created by setup)

Frontend/
├── src/
│   ├── App.jsx       # Main component (CRUD logic)
│   ├── App.css       # Styles
│   └── main.jsx      # Entry point
├── package.json      # NPM packages
├── vite.config.js    # Vite config
└── node_modules/     # Dependencies (created by npm)
```

## Environment Variables

### Backend (.env file)

```env
# MongoDB configuration
MONGODB_HOST=localhost
MONGODB_PORT=27017
MONGODB_USERNAME=admin
MONGODB_PASSWORD=admin123
DATABASE_NAME=user_management

# API
API_V1_STR=/api
PROJECT_NAME=User Management API
```

### Frontend

Frontend API URL is set in `Frontend/src/App.jsx`:
```javascript
const API_BASE_URL = 'http://localhost:8000';
```

In development, requests go directly to `http://localhost:8000/api/users`.

## Common Issues

### Issue: "Cannot connect to MongoDB"

**Solution:**
```bash
# Check MongoDB is running
mongosh

# If not running:
brew services start mongodb-community  # macOS
sudo systemctl start mongodb           # Linux
```

### Issue: "Port 8000 already in use"

**Solution:**
```bash
# Find process using port 8000
lsof -i :8000

# Kill it
kill -9 <PID>

# Or use different port - edit main.py
uvicorn main:app --host 0.0.0.0 --port 8001
```

### Issue: "Port 5173 already in use"

**Solution:**
```bash
# Use different port
npm run dev -- --port 3000
```

### Issue: Virtual environment activation fails

**Solution:**
```bash
# Try with full path
source /path/to/api/venv/bin/activate

# Or recreate it
rm -rf venv
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

### Issue: npm dependencies won't install

**Solution:**
```bash
# Clear cache
npm cache clean --force

# Remove old installation
rm -rf node_modules package-lock.json

# Reinstall
npm install
```

## Development Workflow

### 1. Modify Backend Code

Edit `api/main.py`, `api/models.py`, etc.

FastAPI auto-reloads, but restart if needed:
```bash
# Stop (Ctrl+C) and restart
python main.py
```

### 2. Modify Frontend Code

Edit `Frontend/src/App.jsx`, `Frontend/src/App.css`, etc.

Vite hot-reloads automatically!

### 3. Test Changes

- Backend: http://localhost:8000/docs
- Frontend: http://localhost:5173

No need to restart - changes appear instantly!

## Stopping Services

### Backend
```bash
# In backend terminal
Ctrl+C
```

### Frontend
```bash
# In frontend terminal
Ctrl+C
```

### MongoDB (if running locally)
```bash
brew services stop mongodb-community  # macOS
sudo systemctl stop mongodb           # Linux
```

Or:
```bash
# Stop Docker container
docker stop mongo
```

## Next Steps

- Read [DOCKER.md](DOCKER.md) to test with containers
- Read [KUBERNETES.md](KUBERNETES.md) to deploy to production-like environment
- Check [QUICK_REFERENCE.md](QUICK_REFERENCE.md) for useful commands

## Useful Commands

### Backend Commands

```bash
# Activate virtual environment
source venv/bin/activate

# Deactivate virtual environment
deactivate

# Install new package
pip install package-name

# Generate requirements.txt
pip freeze > requirements.txt

# Run with custom port
python main.py --port 8001
```

### Frontend Commands

```bash
# Install dependencies
npm install

# Start dev server
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview
```

## Production Notes

For production deployment, see [KUBERNETES.md](KUBERNETES.md) instead.

Local development setup is **NOT suitable for production** because:
- No process management
- Direct file access (scalability issues)
- No automatic restarts
- Single instance only
- No load balancing
