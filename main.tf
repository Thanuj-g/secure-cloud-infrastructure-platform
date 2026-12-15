resource "aws_vpc" "company_network" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name        = "company-network"
    Environment = "development"
    Project     = "secure-cloud-infrastructure-platform"
  }
}

