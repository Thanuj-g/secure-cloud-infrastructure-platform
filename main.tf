resource "aws_vpc" "company_network" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name        = "company-network"
    Environment = "development"
    Project     = "secure-cloud-infrastructure-platform"
  }
}

resource "aws_cloudwatch_log_group" "vpc_flow_logs" {
  name              = "/aws/vpc/secure-cloud-infrastructure"
  retention_in_days = 7

  tags = {
    Environment = "development"
    Project     = "secure-cloud-infrastructure-platform"
  }
}

resource "aws_iam_role" "vpc_flow_logs" {
  name = "company-vpc-flow-logs-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "vpc-flow-logs.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy" "vpc_flow_logs" {
  name = "company-vpc-flow-logs-policy"
  role = aws_iam_role.vpc_flow_logs.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "logs:CreateLogStream",
        "logs:PutLogEvents",
        "logs:DescribeLogStreams"
      ]
      Resource = "${aws_cloudwatch_log_group.vpc_flow_logs.arn}:*"
    }]
  })
}

resource "aws_default_security_group" "default" {
  vpc_id = aws_vpc.company_network.id

  ingress = []
  egress  = []

  tags = {
    Name        = "company-default-security-group"
    Environment = "development"
    Project     = "secure-cloud-infrastructure-platform"
  }
}

resource "aws_flow_log" "company_vpc" {
  vpc_id               = aws_vpc.company_network.id
  traffic_type         = "ALL"
  log_destination_type = "cloud-watch-logs"
  log_destination      = aws_cloudwatch_log_group.vpc_flow_logs.arn
  iam_role_arn         = aws_iam_role.vpc_flow_logs.arn

  depends_on = [
    aws_iam_role_policy.vpc_flow_logs
  ]

  tags = {
    Name        = "company-vpc-flow-logs"
    Environment = "development"
    Project     = "secure-cloud-infrastructure-platform"
  }
}

module "networking" {
  source = "./modules/networking"

  vpc_id                    = aws_vpc.company_network.id
  public_subnet_cidr        = "10.0.1.0/24"
  private_subnet_cidr       = "10.0.2.0/24"
  second_public_subnet_cidr = "10.0.3.0/24"
  availability_zone         = "ap-south-1a"
  second_availability_zone  = "ap-south-1b"
  environment               = "development"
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
