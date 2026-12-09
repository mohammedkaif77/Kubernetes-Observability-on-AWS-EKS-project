# Kubernetes Observability on AWS EKS

A cloud-native Kubernetes observability project that provisions Amazon EKS infrastructure using Terraform and establishes monitoring and centralized logging using Helm.

## Project Overview

This project focuses on building an AWS EKS environment with an observability stack to monitor Kubernetes cluster health, application performance, resource utilization, and centralized logs.

The infrastructure is provisioned using Terraform, while Helm is used to deploy Kubernetes monitoring and logging components.

## Architecture

```text
                  AWS Cloud
                      |
                 Amazon VPC
                      |
             Public / Private Subnets
                      |
                 Amazon EKS
                      |
              Kubernetes Cluster
                      |
          +-----------+-----------+
          |                       |
     Monitoring                Logging
          |                       |
   Prometheus                  Fluentd
          |                       |
     Grafana                Elasticsearch
                                  |
                               Kibana
```

## Tech Stack

| Category | Technologies |
|---|---|
| Cloud Provider | AWS |
| Infrastructure as Code | Terraform |
| Container Orchestration | Kubernetes |
| Managed Kubernetes | Amazon EKS |
| Package Manager | Helm |
| Monitoring | Prometheus |
| Visualization | Grafana |
| Centralized Logging | Elasticsearch, Fluentd, Kibana |
| Operating System | Linux |
| Version Control | Git, GitHub |

## Project Objectives

- Provision AWS infrastructure using Terraform.
- Create a VPC with public and private subnets.
- Deploy and configure an Amazon EKS cluster.
- Configure Kubernetes monitoring using Prometheus.
- Visualize cluster and workload metrics through Grafana.
- Establish centralized logging using the EFK stack.
- Access Grafana and Kibana dashboards using Kubernetes port forwarding.

## Repository Structure

```text
Kubernetes-Observability-on-AWS-EKS-project/
│
├── terraform/
│   ├── main.tf
│   ├── provider.tf
│   ├── versions.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── .terraform.lock.hcl
│
├── .gitignore
└── README.md
```

## Deployment Workflow

### 1. Clone the Repository

```bash
git clone https://github.com/mohammedkaif77/Kubernetes-Observability-on-AWS-EKS-project.git
cd Kubernetes-Observability-on-AWS-EKS-project
```

### 2. Initialize Terraform

```bash
cd terraform
terraform init
```

### 3. Validate Configuration

```bash
terraform validate
```

### 4. Review Infrastructure Plan

```bash
terraform plan
```

### 5. Deploy AWS Infrastructure

```bash
terraform apply
```

### 6. Configure Kubernetes Access

```bash
aws eks update-kubeconfig --region <AWS_REGION> --name <CLUSTER_NAME>
```

### 7. Verify Kubernetes Nodes

```bash
kubectl get nodes
```

## Monitoring and Logging

The observability architecture uses:

**Prometheus**
- Collects Kubernetes cluster metrics.
- Monitors node and workload resource utilization.

**Grafana**
- Provides dashboards for visualizing monitoring metrics.
- Helps identify performance issues and resource bottlenecks.

**Elasticsearch**
- Stores and indexes centralized application and infrastructure logs.

**Fluentd**
- Collects and forwards Kubernetes logs to Elasticsearch.

**Kibana**
- Provides a dashboard for searching, analyzing, and visualizing logs.

## Learning Outcomes

- AWS EKS infrastructure provisioning with Terraform.
- Kubernetes cluster administration.
- Helm-based deployment management.
- Monitoring and observability fundamentals.
- Centralized logging architecture.
- Kubernetes troubleshooting and resource monitoring.

## Author

**Mohammed Kaif**

Cloud & DevOps Engineer | AWS | Kubernetes | Terraform | Docker | Jenkins

GitHub: https://github.com/mohammedkaif77
