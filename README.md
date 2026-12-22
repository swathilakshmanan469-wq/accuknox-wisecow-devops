# Wisecow DevOps Project

## Project Overview
Wisecow is a containerized web application deployed using Docker and Kubernetes. This project demonstrates containerization, orchestration, CI/CD automation, TLS configuration, and system monitoring.

## Technologies Used
- Docker
- Kubernetes
- Git and GitHub
- GitHub Actions
- Docker Hub
- Bash Scripting
- Nginx Ingress Controller
- TLS/SSL

## Docker
- Created a Dockerfile to containerize the Wisecow application.
- Built and pushed the Docker image to Docker Hub.

## Kubernetes
- Created Kubernetes Deployment and Service.
- Configured readiness and liveness probes.
- Configured Nginx Ingress for application access.

## HTTPS / TLS
- Generated a self-signed TLS certificate.
- Created a Kubernetes TLS secret.
- Configured HTTPS through Nginx Ingress.

## CI/CD Pipeline
GitHub Actions automatically:
1. Checks out the repository.
2. Sets up Docker Buildx.
3. Logs in to Docker Hub using GitHub Secrets.
4. Builds the Docker image.
5. Pushes the image on pushes to the main branch.

## Monitoring Scripts
- `scripts/system_monitor.sh` – Collects system CPU, memory, disk, and process information.
- `scripts/app_health_checker.sh` – Checks application availability using HTTP status codes.

## Repository
https://github.com/swathilakshmanan469-wq/accuknox-wisecow-devops
