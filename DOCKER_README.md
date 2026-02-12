# Docker Setup for Todo Application

## Overview
This document explains how to build and run the Docker containers for the Todo Web Application.

## Application Architecture
- **Frontend**: Next.js 14.2.17 with React 18.2.0 and TypeScript
- **Backend**: FastAPI with Python 3.11 and SQLite database
- **Database**: SQLite (todo_app.db)

## Docker Images
- `todo-backend:latest` - FastAPI backend server
- `todo-frontend:latest` - Next.js frontend development server

## Prerequisites
- Docker Desktop installed and running
- Git (for cloning the repository)

## Quick Start

### 1. Clone the repository
```bash
git clone <repository-url>
cd hackathon-2-phase-4
```

### 2. Build and run containers
```bash
# Build and start both containers
docker-compose up --build
```

### 3. Access the application
- Frontend: http://localhost:3000
- Backend API: http://localhost:8000
- Backend API Documentation: http://localhost:8000/docs

## Manual Setup

### Build Images

#### Backend Image
```bash
cd backend
docker build -t todo-backend:latest .
```

#### Frontend Image
```bash
cd frontend
docker build -t todo-frontend:latest .
```

### Run Containers

#### Backend Container
```bash
docker run -d --name todo-backend \
  -p 8000:8000 \
  todo-backend:latest
```

#### Frontend Container
```bash
docker run -d --name todo-frontend \
  -p 3000:3000 \
  todo-frontend:latest
```

## Docker Compose (Alternative)

Create a `docker-compose.yml` file:

```yaml
version: '3.8'

services:
  backend:
    build: ./backend
    container_name: todo-backend
    ports:
      - "8000:8000"
    environment:
      - DATABASE_URL=sqlite:///./todo_app.db
    volumes:
      - backend_data:/app/backend

  frontend:
    build: ./frontend
    container_name: todo-frontend
    ports:
      - "3000:3000"
    depends_on:
      - backend

volumes:
  backend_data:
```

Then run:
```bash
docker-compose up --build
```

## Container Management

### Start Containers
```bash
docker start todo-backend todo-frontend
```

### Stop Containers
```bash
docker stop todo-backend todo-frontend
```

### Remove Containers
```bash
docker rm todo-backend todo-frontend
```

### View Logs
```bash
# Backend logs
docker logs todo-backend

# Frontend logs
docker logs todo-frontend
```

### View Running Containers
```bash
docker ps
```

### View All Containers
```bash
docker ps -a
```

## Troubleshooting

### Port Already in Use
If port 8000 or 3000 is already in use:
```bash
# Find process using port 8000
netstat -ano | findstr :8000
# Kill the process
taskkill /PID <PID> /F

# Find process using port 3000
netstat -ano | findstr :3000
# Kill the process
taskkill /PID <PID> /F
```

### Build Issues
If images fail to build:
```bash
# Clean up dangling images
docker image prune -f

# Rebuild with no cache
docker build --no-cache -t todo-backend:latest .
docker build --no-cache -t todo-frontend:latest .
```

### Container Issues
If containers fail to start:
```bash
# Check container logs
docker logs todo-backend
docker logs todo-frontend

# Rebuild and restart
docker rm todo-backend todo-frontend
docker-compose up --build
```

## Development Workflow

### Making Changes
1. Make changes to your code
2. Rebuild the affected image:
   ```bash
   # For backend changes
docker build -t todo-backend:latest backend/

   # For frontend changes
docker build -t todo-frontend:latest frontend/
   ```
3. Restart the container:
   ```bash
docker restart todo-backend todo-frontend
   ```

### Database
The application uses SQLite database. The database file is stored in the backend container at `/app/backend/todo_app.db`.

### Environment Variables
- Backend: `DATABASE_URL` (defaults to SQLite)
- Frontend: No environment variables required for development

## Cleanup

### Remove All Containers and Images
```bash
# Stop all containers
docker stop $(docker ps -q)

# Remove all containers
docker rm $(docker ps -aq)

# Remove all images
docker rmi $(docker images -q)

# Remove all volumes
docker volume prune -f
```

### Remove Only Todo Application
```bash
# Stop and remove containers
docker stop todo-backend todo-frontend
docker rm todo-backend todo-frontend

# Remove images
docker rmi todo-backend:latest todo-frontend:latest
```

## Support
For issues and questions:
1. Check the container logs: `docker logs <container-name>`
2. Verify ports are not in use: `netstat -ano | findstr :8000`
3. Ensure Docker Desktop is running
4. Check if images were built successfully: `docker images`

## License
This project is licensed under the MIT License.

---
**Last Updated**: 2026-02-11
**Version**: 1.0