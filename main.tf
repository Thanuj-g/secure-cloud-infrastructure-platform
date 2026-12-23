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

  vpc_id              = aws_vpc.company_network.id
  public_subnet_cidr  = "10.0.1.0/24"
  private_subnet_cidr = "10.0.2.0/24"
  availability_zone   = "ap-south-1a"
  environment         = "development"
}

module "security" {
  source = "./modules/security"

  vpc_id      = aws_vpc.company_network.id
  environment = "development"
}

module "compute" {
  source = "./modules/compute"

  subnet_id         = module.networking.private_subnet_id
  security_group_id = module.security.application_security_group_id
  environment       = "development"
}
