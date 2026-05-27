resource "aws_db_subnet_group" "recruitment-rds-subnet-group" {
  subnet_ids = [
    aws_subnet.private_rds_recruitment_a.id,
    aws_subnet.private_rds_recruitment_b.id
  ]

  tags = { Name = "recruitment-rds-subnet-group" }
}

resource "aws_db_instance" "recruitment-postgres" {
  identifier = "recruitment-database"
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20

  db_name  = var.db_name
  username = var.db_user
  password = var.db_password

  vpc_security_group_ids = [aws_security_group.recruitment-backend-sg-rds.id]
  db_subnet_group_name   = aws_db_subnet_group.recruitment-rds-subnet-group.name

  publicly_accessible = false
  skip_final_snapshot = true

  storage_encrypted = true

  tags = { Name = "recruitment-database" }
}