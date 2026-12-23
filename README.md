# AWS End-to-End DevOps CI/CD Platform

## 1. Project Overview

This project demonstrates an end-to-end AWS DevOps automation platform using Terraform, GitHub Actions, Docker, Amazon ECR, Kubernetes (K3s), Prometheus and Grafana.

The objective is to automate infrastructure provisioning, continuous integration, continuous deployment, container orchestration and monitoring using AWS-native services and open-source DevOps tools.

## 2. Business Scenario

An organization wants to standardize its application deployment process and eliminate manual infrastructure provisioning and application deployments.

The DevOps team is responsible for building an automated CI/CD platform that provides:

- Infrastructure as Code using Terraform.
- Automated CI/CD using GitHub Actions.
- Secure AWS authentication using GitHub OIDC.
- Container image management using Amazon ECR.
- Kubernetes deployment using K3s.
- Automated deployment verification and rollback.
- Infrastructure and application monitoring using Prometheus and Grafana.
- AWS infrastructure monitoring using CloudWatch.

## 3. Architecture

GitHub → GitHub Actions → AWS IAM OIDC → Amazon ECR → AWS EC2 / K3s → Application Deployment

Prometheus and Grafana provide infrastructure and Kubernetes observability.

Terraform provisions and manages AWS infrastructure.

## Architecture

```mermaid
flowchart TD
    A["Developer"] --> B["GitHub Repository"]
    B --> C["GitHub Actions CI/CD"]

    C --> D["Python Unit Tests"]
    D --> E["Trivy Security Scan"]
    E --> F["Docker Build"]

    C --> G["GitHub OIDC"]
    G --> H["AWS IAM Role"]

    F --> I["Amazon ECR"]
    H --> I

    I --> J["AWS Systems Manager"]
    J --> K["EC2 Ubuntu Instance"]

    K --> L["K3s Kubernetes Cluster"]
    L --> M["Flask Application - 2 Replicas"]

    M --> N["Kubernetes Service"]
    L --> O["Prometheus Monitoring"]

    O --> P["Node Exporter"]
    O --> Q["kube-state-metrics"]
    O --> R["Kubernetes API and cAdvisor"]

    S["Terraform"] --> T["AWS Infrastructure"]
    T --> K

    S --> U["Amazon S3"]
    U --> V["Terraform Remote State"]

    O -. "Future integration" .-> W["Grafana - Planned"]
```

Prometheus collects infrastructure and Kubernetes metrics. Grafana integration is planned.

## 4. Technology Stack

| Category | Technology |
|---|---|
| Cloud | AWS |
| Source Control | Git, GitHub |
| CI/CD | GitHub Actions |
| Infrastructure as Code | Terraform |
| Containerization | Docker |
| Container Registry | Amazon ECR |
| Orchestration | Kubernetes (K3s) |
| Monitoring | Prometheus |
| Visualization | Grafana |
| AWS Monitoring | CloudWatch |
| Access Management | IAM, OIDC, SSM |

## 5. AWS Infrastructure

- Custom VPC
- Single public subnet
- Internet Gateway
- Route table
- Security groups
- IAM roles and policies
- Single EC2 instance
- Amazon ECR repository
- S3 Terraform remote state

## 6. DevOps Implementation

1. Provision infrastructure through Terraform.
2. Configure GitHub Actions authentication using OIDC.
3. Automate application validation and Docker image creation.
4. Push versioned images to Amazon ECR.
5. Deploy applications to Kubernetes.
6. Verify deployments and implement rollback.
7. Monitor infrastructure and Kubernetes workloads.
8. Simulate operational failures and document recovery procedures.

## 7. Cost Optimization

- Single AWS region: ap-south-1.
- Single Availability Zone.
- Single EC2-based K3s cluster.
- No EKS, NAT Gateway, ALB or RDS.
- GitHub-hosted CI/CD runners.
- ECR lifecycle policies.
- Infrastructure teardown when not required.
- No unnecessary snapshots or retained storage.

## 8. Security Practices

- GitHub Actions OIDC authentication.
- IAM least-privilege policies.
- No hardcoded AWS credentials.
- Secure container image handling.
- Kubernetes resource restrictions.
- Container vulnerability scanning.

## 9. Repository Structure

- terraform/: Infrastructure as Code.
- application/: Application and Docker configuration.
- kubernetes/: Kubernetes manifests.
- scripts/: Automation scripts.
- docs/: Technical documentation.
- screenshots/: Project execution evidence.
- .github/workflows/: CI/CD pipelines.

## 10. Project Status

Implementation in progress.
