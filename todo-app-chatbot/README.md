# Todo App Chatbot Helm Chart

This Helm chart deploys the Todo Web Application with FastAPI backend and Next.js frontend.

## Chart Components

The chart includes:

- Backend deployment for the FastAPI application
- Frontend deployment for the Next.js application  
- Services for both backend and frontend
- Configurable ingress and HTTPRoute for routing
- Horizontal Pod Autoscalers (optional)
- ServiceAccount

## Prerequisites

- Kubernetes 1.19+
- Helm 3+

## Configuration

The following table lists the configurable parameters of the todo-app-chatbot chart and their default values.

### General Configuration

| Parameter | Description | Default |
|-----------|-------------|---------|
| `app.name` | Name of the application | `todo-app-chatbot` |
| `app.environment` | Environment name | `local` |
| `app.replicaCount` | Number of application replicas | `1` |

### Backend Configuration

| Parameter | Description | Default |
|-----------|-------------|---------|
| `backend.name` | Name of the backend deployment | `todo-backend` |
| `backend.repository` | Backend image repository | `localhost:5000/todo-backend` |
| `backend.tag` | Backend image tag | `latest` |
| `backend.pullPolicy` | Backend image pull policy | `Always` |
| `backend.port` | Backend port | `8000` |
| `backend.replicaCount` | Number of backend replicas | `1` |
| `backend.resources` | CPU/Memory resource requests/limits | See values.yaml |
| `backend.env` | Backend environment variables | See values.yaml |

### Frontend Configuration

| Parameter | Description | Default |
|-----------|-------------|---------|
| `frontend.name` | Name of the frontend deployment | `todo-frontend` |
| `frontend.repository` | Frontend image repository | `localhost:5000/todo-frontend` |
| `frontend.tag` | Frontend image tag | `latest` |
| `frontend.pullPolicy` | Frontend image pull policy | `Always` |
| `frontend.port` | Frontend port | `3000` |
| `frontend.replicaCount` | Number of frontend replicas | `1` |
| `frontend.resources` | CPU/Memory resource requests/limits | See values.yaml |

### Service Configuration

| Parameter | Description | Default |
|-----------|-------------|---------|
| `service.backend.type` | Backend service type | `ClusterIP` |
| `service.backend.port` | Backend service port | `8000` |
| `service.frontend.type` | Frontend service type | `ClusterIP` |
| `service.frontend.port` | Frontend service port | `3000` |

### Ingress Configuration

| Parameter | Description | Default |
|-----------|-------------|---------|
| `ingress.enabled` | Enable ingress | `false` |
| `ingress.className` | Ingress class name | `""` |
| `ingress.hosts` | Ingress hosts | See values.yaml |

### HTTPRoute Configuration

| Parameter | Description | Default |
|-----------|-------------|---------|
| `httpRoute.enabled` | Enable HTTPRoute | `false` |
| `httpRoute.parentRefs` | Parent references for HTTPRoute | See values.yaml |

### Autoscaling Configuration

| Parameter | Description | Default |
|-----------|-------------|---------|
| `autoscaling.enabled` | Enable autoscaling | `false` |
| `autoscaling.minReplicas` | Minimum replicas | `1` |
| `autoscaling.maxReplicas` | Maximum replicas | `3` |

## Usage

### Installing the Chart

To install the chart with the release name `my-release`:

```bash
helm install my-release .
```

### Upgrading the Chart

To upgrade the chart:

```bash
helm upgrade my-release .
```

### Uninstalling the Chart

To uninstall/delete the `my-release` deployment:

```bash
helm delete my-release
```

## Minikube Setup

For local development with Minikube, make sure to enable the ingress addon:

```bash
minikube addons enable ingress
```

Also, if using local images, make sure to set the Docker environment to Minikube:

```bash
eval $(minikube docker-env)
```

Then build your images with the same names specified in values.yaml:

```bash
docker build -t localhost:5000/todo-backend ./backend
docker build -t localhost:5000/todo-frontend ./frontend
```

## Routing

When ingress or HTTPRoute is enabled, the application routes traffic as follows:
- Requests to `/api/*` are routed to the backend service
- All other requests are routed to the frontend service