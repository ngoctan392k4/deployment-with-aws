########################
# PUBLIC ROUTE TABLE
########################

resource "aws_route_table" "public_recruitment" {
  vpc_id = aws_vpc.recruitment.id
}

resource "aws_route" "internet_access" {
  route_table_id = aws_route_table.public_recruitment.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id = aws_internet_gateway.igw_recruitment.id
}

resource "aws_route_table_association" "public_recruitment_a" {
  subnet_id = aws_subnet.public_recruitment_a.id
  route_table_id = aws_route_table.public_recruitment.id
}

resource "aws_route_table_association" "public_recruitment_b" {
  subnet_id      = aws_subnet.public_recruitment_b.id
  route_table_id = aws_route_table.public_recruitment.id
}



########################
# PRIVATE ROUTE TABLE
########################

resource "aws_route_table" "private_recruitment" {
  vpc_id = aws_vpc.recruitment.id
}

resource "aws_route_table_association" "private_ecs_recruitment_a" {
  subnet_id      = aws_subnet.private_ecs_recruitment_a.id
  route_table_id = aws_route_table.private_recruitment.id
}

resource "aws_route_table_association" "private_ecs_recruitment_b" {
  subnet_id      = aws_subnet.private_ecs_recruitment_b.id
  route_table_id = aws_route_table.private_recruitment.id
}

resource "aws_route_table_association" "private_rds_recruitment_a" {
  subnet_id      = aws_subnet.private_rds_recruitment_a.id
  route_table_id = aws_route_table.private_recruitment.id
}

resource "aws_route_table_association" "private_rds_recruitment_b" {
  subnet_id      = aws_subnet.private_rds_recruitment_b.id
  route_table_id = aws_route_table.private_recruitment.id
}


########################
# S3 gateway
########################

resource "aws_vpc_endpoint" "s3" {
  vpc_id = aws_vpc.recruitment.id
  service_name  = "com.amazonaws.${var.aws_region}.s3"
  vpc_endpoint_type = "Gateway"

  route_table_ids = [
    aws_route_table.private_recruitment.id
  ]
}