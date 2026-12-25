resource "aws_subnet" "public" {
  vpc_id                  = var.vpc_id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = false

  tags = {
    Name        = "company-public-subnet"
    Environment = var.environment
    Project     = "secure-cloud-infrastructure-platform"
  }
}

resource "aws_subnet" "public_secondary" {
  vpc_id                  = var.vpc_id
  cidr_block              = var.second_public_subnet_cidr
  availability_zone       = var.second_availability_zone
  map_public_ip_on_launch = false

  tags = {
    Name        = "company-public-subnet-2"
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

resource "aws_route_table" "public" {
  vpc_id = var.vpc_id

  tags = {
    Name        = "company-public-route-table"
    Environment = var.environment
    Project     = "secure-cloud-infrastructure-platform"
  }
}

resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.main.id
}

resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public_secondary" {
  subnet_id      = aws_subnet.public_secondary.id
  route_table_id = aws_route_table.public.id
}

resource "aws_subnet" "private" {
  vpc_id                  = var.vpc_id
  cidr_block              = var.private_subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = false

  tags = {
    Name        = "company-private-subnet"
    Environment = var.environment
    Project     = "secure-cloud-infrastructure-platform"
  }
}
