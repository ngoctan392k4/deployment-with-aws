resource "aws_ecr_repository" "recruitment-backend" {
  name = "recruitment-backend"
  image_tag_mutability = "MUTABLE"
  force_delete = true
}