resource "aws_vpc" "company_network" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name        = "company-network"
    Environment = "development"
    Project     = "secure-cloud-infrastructure-platform"
  }
}

module "networking" {
  source = "./modules/networking"

  vpc_id             = aws_vpc.company_network.id
  public_subnet_cidr = "10.0.1.0/24"
  availability_zone  = "ap-south-1a"
  environment        = "development"
}
