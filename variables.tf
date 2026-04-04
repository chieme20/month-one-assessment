variable "region" {
  description = "AWS Region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "CIDR block for the TechCorp VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "my_ip" {
  description = "My Public IP for SSH access to the Bastion Host "
  type        = string
}

variable "instance_type_web" {
  description = "Instance type for Web Servers"
  type        = string
  default     = "t3.micro"
}

variable "instance_type_db" {
  description = "Instance type for Database Server"
  type        = string
  default     = "t3.small"
}