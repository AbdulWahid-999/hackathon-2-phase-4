# Minikube Guide for Todo Web Application

This guide explains how to deploy and run the Todo Web Application using Minikube and Helm.

## Prerequisites

1. **Docker**: Make sure Docker is installed and running
2. **Minikube**: Ensure Minikube cluster is running
3. **Helm**: Install Helm for Kubernetes package management
4. **Docker Images**: Both frontend and backend images should be built

## Quick Start Commands

### 1. Start Minikube (if not running)
```bash
# Start minikube with sufficient resources
minikube start --memory=4096 --cpus=2 --driver=docker

# Or with specific settings
minikube start --memory=8192 --cpus=4 --driver=docker
```

### 2. Load Docker Images into Minikube
```bash
# Load backend image
docker save todo-backend:latest | docker exec -i minikube docker load

# Load frontend image
docker save todo-frontend:latest | docker exec -i minikube docker load

# Verify images are loaded
docker exec minikube docker images | grep todo
```

### 3. Deploy with Helm
```bash
# Navigate to Helm chart directory
cd todo-app-chatbot

# Deploy the application
helm install todo-app-chatbot ./

# Check deployment status
helm status todo-app-chatbot
kubectl get pods
kubectl get services
```

### 4. Access the Applications
```bash
# Port forwarding for backend (FastAPI)
kubectl port-forward svc/todo-app-chatbot-backend 8080:8000

# Port forwarding for frontend (Next.js)
kubectl port-forward svc/todo-app-chatbot-frontend 3000:3000
```

### 5. Verify Applications
```bash
# Check backend API
curl http://localhost:8080

# Check frontend application
curl http://localhost:3000
```

## Application URLs

- **Backend API**: http://localhost:8080
- **Frontend UI**: http://localhost:3000

## Useful Commands

### Check Status
```bash
# Check all pods
kubectl get pods

# Check all services
kubectl get services

# Check deployment status
helm status todo-app-chatbot

# Check logs
kubectl logs deployment/todo-app-chatbot-backend
kubectl logs deployment/todo-app-chatbot-frontend
```

### Clean Up
```bash
# Uninstall Helm release
helm uninstall todo-app-chatbot

# Stop minikube
minikube stop

# Delete minikube cluster
minikube delete
```

## Troubleshooting

### Common Issues:

1. **ImagePullBackOff Error**:
   - Ensure images are loaded into minikube
   - Check image names and tags
   - Verify Docker images exist locally

2. **Connection Refused**:
   - Make sure port forwarding is running
   - Check if minikube cluster is healthy
   - Verify Docker daemon is running

3. **Helm Installation Failed**:
   - Ensure Chart.yaml exists in the directory
   - Check Helm configuration
   - Verify Kubernetes context

### Debug Commands:
```bash
# Check minikube status
minikube status

# Check Kubernetes events
kubectl get events --sort-by=.metadata.creationTimestamp

# Describe specific pod
kubectl describe pod <pod-name>

# Check Docker images in minikube
docker exec minikube docker images
```

## Configuration Files

- **Helm Chart**: `todo-app-chatbot/`
- **Values**: `todo-app-chatbot/values.yaml`
- **Templates**: `todo-app-chatbot/templates/`

## Notes

- The application uses port 8080 for backend API and port 3000 for frontend UI
- Port forwarding is required to access services from localhost
- Both applications are already configured to work with Minikube
- Database connection uses Neon (cloud PostgreSQL)

## Example Workflow

```bash
# 1. Start minikube
minikube start

# 2. Load images
docker save todo-backend:latest | docker exec -i minikube docker load
docker save todo-frontend:latest | docker exec -i minikube docker load

# 3. Deploy helm
cd todo-app-chatbot
helm install todo-app-chatbot ./

# 4. Access applications
kubectl port-forward svc/todo-app-chatbot-backend 8080:8000 &
kubectl port-forward svc/todo-app-chatbot-frontend 3000:3000 &

# 5. Verify
curl http://localhost:8080
curl http://localhost:3000
```

## Tips

- Keep minikube running while working on the application
- Use `kubectl port-forward` to access services locally
- Check logs regularly during development
- Use `helm status` to monitor deployment health
- Clean up resources when done with development

---

**Last Updated**: February 2026
**Environment**: Minikube + Helm + Docker
**Applications**: FastAPI Backend + Next.js Frontend