variable "aws_region" {
  type        = string
  description = "Target AWS deployment region"
  default     = "us-east-1"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the custom VPC"
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  type        = string
  description = "CIDR block for the public subnet"
  default     = "10.0.1.0/24"
}

variable "trusted_ssh_ip" {
  type        = string
  description = "Trusted administrative IP address allowed for SSH access (CIDR notation)"
  default     = "203.0.113.50/32" 
}