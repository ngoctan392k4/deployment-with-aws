resource "aws_vpc_endpoint" "ecr_api" {
  vpc_id       = aws_vpc.recruitment.id
  service_name = "com.amazonaws.${var.aws_region}.ecr.api"
  vpc_endpoint_type = "Interface"
  subnet_ids   = [aws_subnet.private_ecs_recruitment_a.id, aws_subnet.private_ecs_recruitment_b.id]
  security_group_ids = [aws_security_group.recruitment-backend-sg-endpoints.id]
  private_dns_enabled = true      # Bật để luôn dùng đường endpoints không dùng đường internet

  tags = { Name = "ecr_api_endpoint" }
}

resource "aws_vpc_endpoint" "ecr_dkr" {
  vpc_id       = aws_vpc.recruitment.id
  service_name = "com.amazonaws.${var.aws_region}.ecr.dkr"
  vpc_endpoint_type = "Interface"
  subnet_ids   = [aws_subnet.private_ecs_recruitment_a.id, aws_subnet.private_ecs_recruitment_b.id]
  security_group_ids = [aws_security_group.recruitment-backend-sg-endpoints.id]
  private_dns_enabled = true      # Bật để luôn dùng đường endpoints không dùng đường internet

  tags = { Name = "ecr_dkr_endpoint" }
}

resource "aws_vpc_endpoint" "logs" {
  vpc_id       = aws_vpc.recruitment.id
  service_name = "com.amazonaws.${var.aws_region}.logs"
  vpc_endpoint_type = "Interface"
  subnet_ids   = [aws_subnet.private_ecs_recruitment_a.id, aws_subnet.private_ecs_recruitment_b.id]
  private_dns_enabled = true      # Bật để luôn dùng đường endpoints không dùng đường internet
  security_group_ids = [aws_security_group.recruitment-backend-sg-endpoints.id]

  tags = { Name = "logs_endpoint" }
}

resource "aws_vpc_endpoint" "ssm" {
  vpc_id = aws_vpc.recruitment.id
  service_name = "com.amazonaws.${var.aws_region}.ssm"
  vpc_endpoint_type = "Interface"
  subnet_ids = [aws_subnet.private_ecs_recruitment_a.id, aws_subnet.private_ecs_recruitment_b.id]
  private_dns_enabled = true      # Bật để luôn dùng đường endpoints không dùng đường internet
  security_group_ids = [aws_security_group.recruitment-backend-sg-endpoints.id]

  tags = { Name = "essm_endpoint" }
}

resource "aws_vpc_endpoint" "secretsmanager" {
  vpc_id            = aws_vpc.recruitment.id
  service_name      = "com.amazonaws.${var.aws_region}.secretsmanager"
  vpc_endpoint_type = "Interface"

  subnet_ids = [
    aws_subnet.private_ecs_recruitment_a.id,
    aws_subnet.private_ecs_recruitment_b.id
  ]

  security_group_ids = [aws_security_group.recruitment-backend-sg-endpoints.id]

  private_dns_enabled = true      # Bật để luôn dùng đường endpoints không dùng đường internet

  tags = { Name = "secretmanager_endpoint" }
}

resource "aws_vpc_endpoint" "sqs" {
  vpc_id = aws_vpc.recruitment.id
  service_name = "com.amazonaws.${var.aws_region}.sqs"
  vpc_endpoint_type = "Interface"
  subnet_ids = [aws_subnet.private_ecs_recruitment_a.id, aws_subnet.private_ecs_recruitment_b.id]
  private_dns_enabled = true      # Bật để luôn dùng đường endpoints không dùng đường internet
  security_group_ids = [aws_security_group.recruitment-backend-sg-endpoints.id]

  tags = { Name = "sqs_endpoint" }
}