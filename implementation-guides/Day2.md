🧩 Step 2: Create DynamoDB Table for State Locking
Table Name
terraform-locks

Create Table
aws dynamodb create-table \
  --table-name terraform-locks \
  --attribute-definitions AttributeName=LockID,AttributeType=S \
  --key-schema AttributeName=LockID,KeyType=HASH \
  --billing-mode PAY_PER_REQUEST \
  --region ap-south-1


📌 One DynamoDB table is enough for all environments

🧩 Step 3: Configure Backend per Environment
environments/production/backend.tf
terraform {
  backend "s3" {
    bucket         = "terraform-state-mycompany-prod"
    key            = "eks/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}

environments/staging/backend.tf
terraform {
  backend "s3" {
    bucket         = "terraform-state-mycompany-staging"
    key            = "eks/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}

environments/testing/backend.tf
terraform {
  backend "s3" {
    bucket         = "terraform-state-mycompany-testing"
    key            = "eks/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}

🧩 Step 4: Initialize Terraform
cd terraform/environments/staging
terraform init


Expected output:

Successfully configured the backend "s3"!


Repeat for:

cd ../testing
terraform init

cd ../production
terraform init

🧩 Step 5: Verify State Isolation
aws s3 ls s3://terraform-state-mycompany-prod/eks/
aws s3 ls s3://terraform-state-mycompany-staging/eks/
aws s3 ls s3://terraform-state-mycompany-testing/eks/


✔️ Each environment has its own isolated state

🔐 State Locking Test

Run terraform apply in parallel:

Error acquiring the state lock


✔️ Confirms DynamoDB locking works

☸️ Kubernetes & EKS Overview

Managed EKS cluster

Managed Node Groups with auto-scaling

Private subnets for nodes

IAM Roles for cluster & nodes

IRSA for pod-level AWS access

🌍 Ingress & Traffic Management

AWS ALB Ingress Controller

Path & host-based routing

Internet-facing ALB

Kubernetes-native ingress

🗄️ Database Layer

Amazon RDS MySQL

Private subnet deployment

Security groups restricted to EKS

Environment-based sizing

📦 Container Registry

Amazon ECR

Lifecycle policies

CI/CD ready

📊 Monitoring & Observability

CloudWatch (infra & control plane)

Prometheus (cluster metrics)

Grafana (dashboards)

🔁 GitOps: Helm + Argo CD
Tool Responsibility Split
Tool	Responsibility
Terraform	Infrastructure
Helm	Kubernetes packaging
Argo CD	Continuous deployment
Git	Source of truth
GitOps Flow
Git Push → Argo CD detects change → Helm deploys → EKS updated


Automated sync

Self-healing enabled

Drift correction enforced

🚀 Deployment Flow
cd terraform/environments/staging
terraform apply


Applications are deployed via Argo CD, not Terraform.

🧠 Best Practices Followed

Modular Terraform design

Environment isolation

No hard-coded values

Least-privilege IAM

GitOps-based deployments

Production-safe state handling

📄 Resume-Ready Summary

Designed and implemented a production-grade Kubernetes platform on AWS using Terraform. Built a multi-environment architecture with isolated remote state, reusable modules, Amazon EKS, ALB ingress, RDS MySQL, ECR, IAM with IRSA, and full observability. Implemented GitOps-based application delivery using Helm and Argo CD for automated, self-healing deployments.