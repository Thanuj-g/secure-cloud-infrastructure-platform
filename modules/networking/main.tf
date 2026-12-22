resource "aws_subnet" "public" {
  vpc_id                  = var.vpc_id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = true

  tags = {
    Name        = "company-public-subnet"
    Environment = var.environment
    Project     = "secure-cloud-infrastructure-platform"
  }
}

resource "aws_internet_gateway" "main" {
  vpc_id = var.vpc_id

  tags = {
    Name        = "company-internet-gateway"
    Environment = var.environment
    Project     = "secure-cloud-infrastructure-platform"
  }
}
