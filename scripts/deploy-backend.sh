#!/bin/bash
set -e

ECR_REPOSITORY=$1
AWS_REGION=$2
IMAGE_TAG=latest

cd backend

docker build -t recruitment-backend .

docker tag recruitment-backend:latest $ECR_REPOSITORY:$IMAGE_TAG

ECR_REGISTRY=$(echo $ECR_REPOSITORY | cut -d'/' -f1)

aws ecr get-login-password --region $AWS_REGION | docker login --username AWS --password-stdin $ECR_REGISTRY

docker push $ECR_REPOSITORY:$IMAGE_TAG