resource "aws_instance" "application" {
  ami                    = "ami-0f5ee92e2d63afc18"
  instance_type          = "t2.micro"
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]

  tags = {
    Name        = "company-application-server"
    Environment = var.environment
    Project     = "secure-cloud-infrastructure-platform"
  }
}


