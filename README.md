# Wisecow Application – Kubernetes Deployment on AWS With TLS

working project URL - https://a90d5f04399d541d5a8e04275f832486-1426783965.ap-south-1.elb.amazonaws.com/

## Project Overview
This project demonstrates the containerisation and deployment of the Wisecow application on **Amazon EKS** using Docker, Kubernetes, TLS, Amazon ECR, and GitHub Actions.

It includes an automated CI/CD pipeline that builds and pushes Docker images to ECR and deploys updates to Kubernetes.

## Technology Stack
- **Cloud:** AWS
- **Containerisation:** Docker
- **Container Registry:** Amazon ECR
- **Orchestration:** Kubernetes (Amazon EKS)
- **CI/CD:** GitHub Actions
- **Ingress:** NGINX Ingress Controller
- **Security:** Kubernetes TLS Secret, AWS IAM OIDC

## Architecture

```text
Developer
   |
   v
GitHub Repository
   |
   v
GitHub Actions
   |
   v
Docker Build
   |
   v
Amazon ECR
   |
   v
Amazon EKS
   |
   v
Kubernetes Deployment
   |
   v
NGINX Ingress Controller
   |
   v
HTTPS Access
```

## Key Features

- Dockerised Wisecow application.
- Kubernetes Deployment and Service.
- Application hosted on Amazon EKS.
- Automated CI/CD using GitHub Actions.
- Docker images stored in Amazon ECR.
- NGINX Ingress Controller for external access.
- HTTPS communication using a self-signed TLS certificate.
- AWS authentication through IAM OIDC without storing long-lived access keys in GitHub.

## Repository Structure

```text
wisecow-kubernetes-deployment/
├── .github/workflows/ci-cd.yaml
├── kubernetes/
│   ├── deployment.yaml
│   ├── service.yaml
│   └── ingress.yaml
├── wisecow.sh
├── Dockerfile
├── .dockerignore
├── .gitignore
├── LICENSE
└── README.md
```

## Author

**Anurag Sharma**

- Project: [Wisecow Kubernetes Deployment](https://github.com/Lozzbytech/wisecow-kubernetes-deployment)

---