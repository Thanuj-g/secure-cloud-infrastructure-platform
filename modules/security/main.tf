resource "aws_security_group" "load_balancer" {
  name        = "company-load-balancer-sg"
  description = "Allow HTTP and HTTPS traffic to the load balancer"
  vpc_id      = var.vpc_id

  ingress {
    description = "Allow HTTP traffic"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTPS traffic"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow HTTP traffic to application servers"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["10.0.2.0/24"]
  }

  tags = {
    Name        = "company-load-balancer-sg"
    Environment = var.environment
    Project     = "secure-cloud-infrastructure-platform"
  }
}

resource "aws_security_group" "application" {
  name        = "company-application-sg"
  description = "Allow HTTP traffic only from the load balancer"
  vpc_id      = var.vpc_id

  ingress {
    description     = "Allow HTTP from load balancer"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.load_balancer.id]
  }

  egress {
    description = "Allow outbound HTTPS traffic"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "company-application-sg"
    Environment = var.environment
    Project     = "secure-cloud-infrastructure-platform"
  }
}

