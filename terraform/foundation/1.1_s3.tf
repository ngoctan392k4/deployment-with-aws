resource "random_id" "suffix" {
  byte_length = 4
}

# Bucket for static web

resource "aws_s3_bucket" "recruitment_frontend" {
  bucket = "recruitment-static-web-${random_id.suffix.hex}"
  force_destroy = true

  tags = {
    Name = "recruitment_frontend"
  }
}

resource "aws_s3_bucket_public_access_block" "recruitment_frontend" {
  bucket = aws_s3_bucket.recruitment_frontend.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_policy" "frontend_policy" {
  bucket = aws_s3_bucket.recruitment_frontend.id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Principal = {
          Service = "cloudfront.amazonaws.com"
        },
        Action = "s3:GetObject",
        Resource = "${aws_s3_bucket.recruitment_frontend.arn}/*",
        Condition = {
          StringEquals = {
            "AWS:SourceArn" = aws_cloudfront_distribution.cdn.arn
          }
        }
      }
    ]
  })
}

# Bucket for CV storage

resource "aws_s3_bucket" "recruitment-cv" {
  bucket = "recruitment-cv-${random_id.suffix.hex}"
  force_destroy = true
  
  tags = {
    Name = "recruitment-cv"
  }
}

resource "aws_s3_bucket_public_access_block" "recruitment-cv" {
  bucket = aws_s3_bucket.recruitment-cv.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}