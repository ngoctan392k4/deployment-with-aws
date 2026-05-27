resource "aws_security_group" "recruitment-backend-sg-alb" {
  vpc_id = aws_vpc.recruitment.id

  ingress {
    from_port = 80
    to_port   = 80
    protocol  = "tcp"
    # CloudFront VPC Origin managed prefix list
    prefix_list_ids = [data.aws_ec2_managed_prefix_list.cloudfront_vpc_origin.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "recruitment-backend-sg-alb" }
}

resource "aws_security_group" "recruitment-backend-sg-ecs" {
  vpc_id = aws_vpc.recruitment.id

  ingress {
    from_port       = 8000
    to_port         = 8000
    protocol        = "tcp"
    security_groups = [aws_security_group.recruitment-backend-sg-alb.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "recruitment-backend-sg-ecs" }
}

resource "aws_security_group" "recruitment-backend-sg-rds" {
  vpc_id = aws_vpc.recruitment.id

  ingress {
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [aws_security_group.recruitment-backend-sg-ecs.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "recruitment-backend-sg-rds" }
}

resource "aws_security_group" "recruitment-backend-sg-endpoints" {
  vpc_id = aws_vpc.recruitment.id

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    security_groups = [aws_security_group.recruitment-backend-sg-ecs.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "recruitment-backend-sg-endpoints" }
}