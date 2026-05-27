# Recruitment Application Deployment with AWS Cloud Services Guidline

- [Recruitment Application Deployment with AWS Cloud Services Guidline](#recruitment-application-deployment-with-aws-cloud-services-guidline)
- [Step 1: Docker Image Preparation](#step-1-docker-image-preparation)
- [Step 3: Run the following command line](#step-3-run-the-following-command-line)
- [Step 4: Push build version into S3 static web](#step-4-push-build-version-into-s3-static-web)

# Step 1: Docker Image Preparation
1. Create ECR named `recruitment-backend`
2. Package container image
   ```powershell
      docker build -t recruitment-backend .
   ```
3. Create tag for image
   ```powershell
      docker tag recruitment-backend:latest <ecr_repository_uri>:latest
   ```
4. Configure aws CLI
   ```powershell
      aws configure
   ```

5. Login ecr 
   - If using window => using CMD instead of powershell 
   ```cmd
      aws ecr get-login-password --region <your_region>| docker login --username AWS --password-stdin <ecr_uri>
   ```

6. Push image to ECR 
   ```powershell
      docker push <ecr_repository_uri>:latest
   ```
---


# Step 3: Run the following command line
```powershell
   terraform init
   terraform plan
   terraform apply
```

- Then enter value for image URI, db_name, db_user and db_password

# Step 4: Push build version into S3 static web 