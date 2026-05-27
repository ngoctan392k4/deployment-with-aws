resource "aws_secretsmanager_secret" "secretsmanager-source" {
  name = "recruitment"
}

resource "aws_secretsmanager_secret_version" "secretsmanager-source" {
  secret_id = aws_secretsmanager_secret.secretsmanager-source.id

  secret_string = jsonencode({
    DB_HOST     = aws_db_instance.recruitment-postgres.address
    DB_PORT     = tostring(aws_db_instance.recruitment-postgres.port)
    DB_NAME     = var.db_name
    DB_USER     = var.db_user
    DB_PASSWORD = var.db_password
    S3_BUCKET   = aws_s3_bucket.recruitment-cv.bucket
  })
}
