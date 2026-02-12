@echo off
REM Script to build images in minikube's Docker environment and update the deployment

echo Setting Docker environment to minikube...
for /f "tokens=*" %%i in ('"C:\Users\All Users\chocolatey\bin\minikube.exe" -p minikube docker-env --shell cmd ^| findstr /v "REM"') do (
    if not "%%i" == "" (
        set "%%i"
    )
)

REM Build the backend image in minikube's Docker environment
echo Building backend image in minikube environment...
docker build -t todo-backend:latest ../backend

REM Build the frontend image in minikube's Docker environment  
echo Building frontend image in minikube environment...
docker build -t todo-frontend:latest ../frontend

echo Images built successfully in minikube's Docker environment!

REM Update the deployments to use the local images
echo Updating deployments to use local images...
kubectl patch deployment todo-app-chatbot-backend -p "{\"spec\":{\"template\":{\"spec\":{\"containers\":[{\"name\":\"todo-backend\",\"imagePullPolicy\":\"Never\"}]}}}}"
kubectl patch deployment todo-app-chatbot-frontend -p "{\"spec\":{\"template\":{\"spec\":{\"containers\":[{\"name\":\"todo-frontend\",\"imagePullPolicy\":\"Never\"}]}}}}"

echo Deployments updated successfully!
echo Now deleting the old pods to trigger new ones with the correct images...
kubectl delete pod -l app.kubernetes.io/component=backend
kubectl delete pod -l app.kubernetes.io/component=frontend

echo Done! Check the status with: kubectl get pods