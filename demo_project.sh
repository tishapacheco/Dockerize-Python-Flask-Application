#!/bin/bash
set -e  # stop script if build fails

echo "Cleaning up old container (if any)..."
docker stop python-flask-application 2>/dev/null || true
docker rm python-flask-application 2>/dev/null || true

echo "Building Docker image..."
docker build -t my-flask-app .

echo "Running Docker container..."
docker run -d -p 5000:5000 --name python-flask-application -v C:/Users/user/Desktop/Devops-Projects/aws-projects/Dockerize_python_flask_application/Dockerize-python-flask-application:/app \
 my-flask-app

echo "App is running at: http://localhost:5000"
