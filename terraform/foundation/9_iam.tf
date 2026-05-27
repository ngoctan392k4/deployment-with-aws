##########################
# ECS TASK EXECUTION ROLE
##########################

resource "aws_iam_role" "ecs-execution-role" {
  name = "ecs-execution-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Principal = {
        Service = "ecs-tasks.amazonaws.com"
      },
      Action = "sts:AssumeRole"
    }]
  })
}


resource "aws_iam_role_policy_attachment" "ecs_exec" {
  role = aws_iam_role.ecs-execution-role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}


resource "aws_iam_role_policy" "ssm_access" {
  name = "SSM-GetParam-Policy"
  role = aws_iam_role.ecs-execution-role.id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Action = [
        "ssm:GetParameters",
        "ssm:GetParameter"
      ],
      Resource = "arn:aws:ssm:*:*:parameter/demo/*"
    }]
  })
}

resource "aws_iam_role_policy" "ecs_secrets_access" {
  role = aws_iam_role.ecs-execution-role.id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Action = [
          "secretsmanager:GetSecretValue",
          "kms:Decrypt"
        ],
        Resource = "*"
      }
    ]
  })
}

##########################
# ECS TASK ROLE 
##########################
resource "aws_iam_role" "ecs-task-role" {
  name = "ecs-task-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Principal = {
        Service = "ecs-tasks.amazonaws.com"
      },
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy" "S3-PutGet-Policy" {
  name = "S3-PutGet-Policy"
  role = aws_iam_role.ecs-task-role.id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Action = [
        "s3:PutObject",
        "s3:GetObject"
      ],
      Resource = "arn:aws:s3:::${aws_s3_bucket.recruitment-cv.bucket}/*"
    }]
  })
}

resource "aws_iam_role_policy" "secrets_access_task" {
  role = aws_iam_role.ecs-task-role.id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Action = [
        "secretsmanager:GetSecretValue"
      ],
      Resource = "*"
    }]
  })
}