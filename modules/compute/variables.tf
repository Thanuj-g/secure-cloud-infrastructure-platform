variable "subnet_id" {
  description = "ID of the subnet where the application server will run"
  type        = string
}

variable "security_group_id" {
  description = "Security group ID assigned to the application server"
  type        = string
}

variable "environment" {
  description = "Deployment environment name"
  type        = string
}
