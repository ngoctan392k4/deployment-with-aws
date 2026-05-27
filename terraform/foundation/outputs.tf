output "aws_region" {
  value = var.aws_region
}

output "vpc_id" {
  value = aws_vpc.recruitment.id
}

output "private_ecs_recruitment_a_id" {
  value = aws_subnet.private_ecs_recruitment_a.id
}

output "private_ecs_recruitment_b_id" {
  value = aws_subnet.private_ecs_recruitment_b.id
}


output "execution_role_arn" {
  value = aws_iam_role.ecs-execution-role.arn
}

output "task_role_arn" {
  value = aws_iam_role.ecs-task-role.arn
}


output "ecs_sg_id" {
  value = aws_security_group.recruitment-backend-sg-ecs.id
}


output "target_group_arn" {
  value = aws_lb_target_group.recruitment_target_group.arn
}

output "recruitment-listener" {
  value = aws_lb_listener.recruitment-listener
}

output "ecr_repo_url" {
  value = aws_ecr_repository.recruitment-backend.repository_url
}

output "frontend_bucket_domain_name" {
  value = aws_s3_bucket.recruitment_frontend.bucket_regional_domain_name
}

output "frontend_bucket_name" {
  value = aws_s3_bucket.recruitment_frontend.id
}

output "alb_domain_name" {
  value = aws_lb.recruitment_backend_alb.dns_name
}

output "alb_arn" {
  value = aws_lb.recruitment_backend_alb.arn
}

output "secrets_arn" {
  value = aws_secretsmanager_secret.secretsmanager-source.arn
}

output "cloudfront_domain_name" {
  value = aws_cloudfront_distribution.cdn.domain_name
}

output "logs_name" {
  value = aws_cloudwatch_log_group.ecs_backend_logs.name
}