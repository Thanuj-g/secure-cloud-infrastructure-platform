variable "vpc_id" {
  description = "ID of the VPC where the public subnet will be created"
  type        = string
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
}

variable "availability_zone" {
  description = "AWS availability zone for the public subnet"
  type        = string
}

variable "second_availability_zone" {
  description = "AWS availability zone for the second public subnet"
  type        = string
}

variable "environment" {
  description = "Deployment environment name"
  type        = string
}

variable "private_subnet_cidr" {
  description = "CIDR block for the private subnet"
  type        = string
}

variable "second_public_subnet_cidr" {
  description = "CIDR block for the second public subnet"
  type        = string
}
