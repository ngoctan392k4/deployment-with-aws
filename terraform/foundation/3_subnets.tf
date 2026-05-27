########################
# PUBLIC SUBNETS 
########################

resource "aws_subnet" "public_recruitment_a" {
  vpc_id = aws_vpc.recruitment.id
  cidr_block = "10.0.0.0/20"
  availability_zone  = "${var.aws_region}a"
  map_public_ip_on_launch = true
  tags = { Name = "public_recruitment_a" }
}

resource "aws_subnet" "public_recruitment_b" {
  vpc_id = aws_vpc.recruitment.id
  cidr_block = "10.0.16.0/20"
  availability_zone = "${var.aws_region}b"
  map_public_ip_on_launch = true
  tags = { Name = "public_recruitment_b" }
}

########################
# PRIVATE SUBNETS
########################

resource "aws_subnet" "private_ecs_recruitment_a" {
  vpc_id = aws_vpc.recruitment.id
  cidr_block = "10.0.128.0/20"
  availability_zone = "${var.aws_region}a"
  tags = { Name = "private_ecs_recruitment_a" }
}

resource "aws_subnet" "private_ecs_recruitment_b" {
  vpc_id = aws_vpc.recruitment.id
  cidr_block = "10.0.144.0/20"
  availability_zone = "${var.aws_region}b"
  tags = { Name = "private_ecs_recruitment_b" }
}

resource "aws_subnet" "private_rds_recruitment_a" {
    vpc_id = aws_vpc.recruitment.id 
    cidr_block = "10.0.160.0/20"
    availability_zone = "${var.aws_region}a"
    tags = { Name = "private_rds_recruitment_a" }
}

resource "aws_subnet" "private_rds_recruitment_b" {
    vpc_id = aws_vpc.recruitment.id 
    cidr_block = "10.0.176.0/20"
    availability_zone = "${var.aws_region}b"
    tags = { Name = "private_rds_recruitment_b" }
}

########################
# INTERNET GATEWAY 
########################

resource "aws_internet_gateway" "igw_recruitment" {
  vpc_id = aws_vpc.recruitment.id
  tags = { Name = "igw_recruitment" }
}