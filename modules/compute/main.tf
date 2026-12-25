resource "aws_iam_role" "application" {
  name = "company-application-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })

  tags = {
    Name        = "company-application-role"
    Environment = var.environment
    Project     = "secure-cloud-infrastructure-platform"
  }
}

resource "aws_iam_instance_profile" "application" {
  name = "company-application-instance-profile"
  role = aws_iam_role.application.name
}

resource "aws_instance" "application" {
  ami                    = "ami-0f5ee92e2d63afc18"
  instance_type          = "t3.micro"
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  ebs_optimized          = true
  monitoring             = true
  iam_instance_profile   = aws_iam_instance_profile.application.name

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    volume_type = "gp3"
    encrypted   = true
  }

  tags = {
    Name        = "company-application-server"
    Environment = var.environment
    Project     = "secure-cloud-infrastructure-platform"
  }
}


