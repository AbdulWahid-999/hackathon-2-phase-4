@echo off
REM Script to render Helm templates and validate them with kubectl

REM Check if Helm is installed
helm version >nul 2>&1
if %errorlevel% neq 0 (
    echo Helm is not installed. Installing Helm...
    REM Download and install Helm
    curl -fsSL -o install-helm.sh https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3
    if %errorlevel% neq 0 (
        echo Failed to download Helm installer
        exit /b 1
    )
    bash install-helm.sh
    if %errorlevel% neq 0 (
        echo Failed to install Helm
        exit /b 1
    )
)

REM Render the templates
echo Rendering Helm templates...
helm template todo-app-test C:\Users\goku\MyWebsiteProjects\hackathon-2-phase-4\todo-app-chatbot --output-dir rendered-templates

if %errorlevel% neq 0 (
    echo Failed to render Helm templates
    exit /b 1
)

echo Templates rendered successfully in rendered-templates directory

REM Validate the rendered templates with kubectl
echo Validating rendered templates with kubectl...
for /r rendered-templates %%f in (*.yaml) do (
    if exist "%%f" (
        echo Validating %%f
        kubectl apply --dry-run=client -f "%%f"
        if %errorlevel% neq 0 (
            echo Validation failed for %%f
            exit /b 1
        )
    )
)

echo All templates validated successfully!