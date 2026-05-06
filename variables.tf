variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "terraform-project"
}

variable "db_username" {
  description = "Database username"
  type        = string
  default     = "adminuser"
}

variable "db_password" {
  description = "Database password"
  type        = string
  default     = "Admin1234!"
  sensitive   = true
}