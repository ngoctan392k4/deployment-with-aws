provider "aws" {
  region = "${var.aws_region}"
}

# CloudFront VPC Origin managed prefix list
data "aws_ec2_managed_prefix_list" "cloudfront_vpc_origin" {
  name = "com.amazonaws.global.cloudfront.origin-facing"
}