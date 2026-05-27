#!/bin/bash
set -e

echo "Destroying application"
cd terraform/app
terraform init
terraform destroy -auto-approve
cd ../..


echo "Destroying foundation"
cd terraform/foundation
terraform init
terraform destroy -auto-approve
cd ../..

echo "Destroyed All"