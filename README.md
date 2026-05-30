# Deployment with AWS

- [Deployment with AWS](#deployment-with-aws)
  - [Architecture Overview](#architecture-overview)
  - [Main AWS Components](#main-aws-components)
    - [Foundation Layer](#foundation-layer)
    - [Application Layer](#application-layer)
  - [Folder Structure](#folder-structure)
  - [Prerequisites](#prerequisites)
  - [Deployment Flow](#deployment-flow)
    - [1. Build and push the backend image](#1-build-and-push-the-backend-image)
    - [2. Provision the foundation layer](#2-provision-the-foundation-layer)
    - [3. Deploy the application layer](#3-deploy-the-application-layer)
    - [4. Deploy the frontend](#4-deploy-the-frontend)
  - [Helper Scripts](#helper-scripts)
  - [Important Terraform Outputs](#important-terraform-outputs)
  - [Cleanup](#cleanup)


## Architecture Overview

![AWS deployment architecture](assets/deployment-architecture.png)

Main flow:

1. Users access the frontend through CloudFront.
2. When user perform activities, the frontend calls the backend service through the Application Load Balancer.
3. The backend runs on ECS Fargate inside private subnets.
4. The Application Load Balancer receives traffic for the backend.
5. The backend connects to PostgreSQL on RDS and reads sensitive configuration from Secrets Manager.
6. The backend image is stored in ECR and logs are stored in CloudWatch.

## Main AWS Components

### Foundation Layer

The foundation resources live under `terraform/foundation` and provision:

- VPC, public/private subnets, route tables, and security groups
- Application Load Balancer for the backend
- RDS PostgreSQL
- S3 bucket for the frontend and related static hosting resources
- ECR repository for the backend image
- CloudFront distribution for the frontend
- CloudWatch log group for ECS
- Secrets Manager for sensitive environment variables
- IAM roles for ECS execution and task permissions

### Application Layer

The application resources live under `terraform/app` and deploy:

- ECS cluster
- ECS task definition for the backend container
- ECS service running the backend on Fargate
- Service attachment to the ALB target group

## Folder Structure

- `assets/` contains the architecture diagram
- `scripts/` contains helper scripts for deploy and destroy operations
- `terraform/foundation/` contains shared infrastructure resources
- `terraform/app/` contains the backend application deployment resources

## Prerequisites

- AWS CLI configured with the required permissions
- Terraform installed
- Docker installed for building the backend image
- Database values available: `db_name`, `db_user`, and `db_password`
- Backend image built and pushed to ECR

## Deployment Flow

### 1. Build and push the backend image

```powershell
docker build -t recruitment-backend .
docker tag recruitment-backend:latest <ecr_repository_uri>:latest
aws ecr get-login-password --region <your_region> | docker login --username AWS --password-stdin <ecr_uri>
docker push <ecr_repository_uri>:latest
```

### 2. Provision the foundation layer

```powershell
cd terraform/foundation
terraform init
terraform plan
terraform apply
```

### 3. Deploy the application layer

```powershell
cd ../app
terraform init
terraform plan
terraform apply
```

### 4. Deploy the frontend

After the frontend is built, upload the static files to the frontend S3 bucket and let CloudFront serve the content publicly.

## Helper Scripts

The `scripts/` folder includes scripts for deploying workflows with automation to push code and docker image to AWS. This can be used to deploy instead of running terreform in each folder.

- `deploy-all.sh`
- `deploy-backend.sh`
- `deploy-frontend.sh`
- `destroy.sh`

## Important Terraform Outputs

After applying the infrastructure, Terraform exports several values used for deployment and application configuration:

- `ecr_repo_url`
- `alb_domain_name`
- `cloudfront_domain_name`
- `frontend_bucket_name`
- `secrets_arn`
- `logs_name`

## Cleanup

When the environment is no longer needed, run the destroy script or use `terraform destroy` in each layer to avoid unnecessary AWS costs.
