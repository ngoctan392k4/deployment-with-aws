variable "aws_region" {
  description = "AWS Region"
  type = string
}

variable "db_name" {
  type    = string
  default = "recruitment"
}

variable "db_user" {
  type    = string
  default = "postgres"
}

variable "db_password" {
  type      = string
  sensitive = true
}