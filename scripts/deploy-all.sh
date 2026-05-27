#!/bin/bash
set -e

echo "Set up base service"
cd terraform/foundation
terraform init
terraform plan
terraform apply -var-file="example.tfvars" -auto-approve

ECR_REPOSITORY=$(terraform output -raw ecr_repo_url)
FRONTEND_BUCKET=$(terraform output -raw frontend_bucket_name)
AWS_REGION=$(terraform output -raw aws_region)

cd ../..

echo "Upload frontend"
./scripts/deploy-frontend.sh $FRONTEND_BUCKET

echo "Upload Backend"
./scripts/deploy-backend.sh $ECR_REPOSITORY $AWS_REGION

echo "Set up service for application layer"
cd terraform/app
terraform init
terraform plan
terraform apply -auto-approve

cd ../..

echo "Done"