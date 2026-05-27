resource "aws_cloudwatch_log_group" "ecs_backend_logs" {
  name = "/ecs/recruitment-backend"
  retention_in_days = 7  
  
  tags = {
    Name = "/ecs/recruitment-backend"
  }
}