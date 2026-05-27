resource "aws_lb_target_group" "recruitment_target_group" {
  name = "recruitment-target-group"
  port = 8000
  protocol = "HTTP"
  vpc_id = aws_vpc.recruitment.id
  target_type = "ip"

  health_check {
    path = "/api/health"
    protocol = "HTTP"
    matcher = "200"
    interval = 30
    timeout = 5
    healthy_threshold = 3
    unhealthy_threshold = 3
  }

  tags = {
    Name = "recruitment-target-group"
  }
}


resource "aws_lb" "recruitment_backend_alb" {
  name = "recruitment-backend-alb"
  internal = true
  load_balancer_type = "application"

  subnets = [
    aws_subnet.private_ecs_recruitment_a.id,
    aws_subnet.private_ecs_recruitment_b.id
  ]

  security_groups = [
    aws_security_group.recruitment-backend-sg-alb.id
  ]

  tags = {
    Name = "recruitment-backend-alb"
  }
}


resource "aws_lb_listener" "recruitment-listener" {
  load_balancer_arn = aws_lb.recruitment_backend_alb.arn
  port = 80
  protocol = "HTTP"

  default_action {
    type = "forward"
    target_group_arn = aws_lb_target_group.recruitment_target_group.arn
  }
}