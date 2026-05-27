
##################
# ECS CLUSTER 
##################

resource "aws_ecs_cluster" "recruitment-ecs-cluster" {
  name = "recruitment-ecs-cluster"
}

##################
# TASK DEFINITION
##################

resource "aws_ecs_task_definition" "recruitment-backend" {
  family = "recruitment-backend"
  requires_compatibilities = ["FARGATE"]
  network_mode = "awsvpc"
  cpu = "256"
  memory = "512"

  execution_role_arn = data.terraform_remote_state.foundation.outputs.execution_role_arn
  task_role_arn      = data.terraform_remote_state.foundation.outputs.task_role_arn

  container_definitions = jsonencode([
    {
      name  = "recruitment-backend"
      image = "${data.terraform_remote_state.foundation.outputs.ecr_repo_url}:latest"

      portMappings = [
        {
          containerPort = 8000
          protocol = "tcp"
        }
      ]

      secrets = [
        { name = "DB_HOST", valueFrom = "${data.terraform_remote_state.foundation.outputs.secrets_arn}:DB_HOST::" },
        { name = "DB_PORT", valueFrom = "${data.terraform_remote_state.foundation.outputs.secrets_arn}:DB_PORT::" },
        { name = "DB_USER", valueFrom = "${data.terraform_remote_state.foundation.outputs.secrets_arn}:DB_USER::" },
        { name = "DB_PASSWORD", valueFrom = "${data.terraform_remote_state.foundation.outputs.secrets_arn}:DB_PASSWORD::" },
        { name = "DB_NAME", valueFrom = "${data.terraform_remote_state.foundation.outputs.secrets_arn}:DB_NAME::" },
        { name = "S3_BUCKET", valueFrom = "${data.terraform_remote_state.foundation.outputs.secrets_arn}:S3_BUCKET::" }
      ]

      environment = [
        { name = "PORT", value = "8000" },
        { name = "CORS_ORIGIN", value = "https://${data.terraform_remote_state.foundation.outputs.cloudfront_domain_name}" }
      ]

      logConfiguration = {
        logDriver = "awslogs"
        options = {
          awslogs-group = data.terraform_remote_state.foundation.outputs.logs_name
          awslogs-region = data.terraform_remote_state.foundation.outputs.aws_region
          awslogs-stream-prefix = "ecs"
        }
      }
    }
  ])
}


##################
# ECS SERVICE
##################

resource "aws_ecs_service" "recruitment-backend-service" {
  name = "recruitment-backend-service"
  cluster = aws_ecs_cluster.recruitment-ecs-cluster.id
  task_definition = aws_ecs_task_definition.recruitment-backend.arn
  desired_count = 1
  launch_type = "FARGATE"

  network_configuration {
    subnets = [
      data.terraform_remote_state.foundation.outputs.private_ecs_recruitment_a_id,
      data.terraform_remote_state.foundation.outputs.private_ecs_recruitment_b_id
    ]
    security_groups  = [data.terraform_remote_state.foundation.outputs.ecs_sg_id]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = data.terraform_remote_state.foundation.outputs.target_group_arn
    container_name   = "recruitment-backend"
    container_port   = 8000
  }

}