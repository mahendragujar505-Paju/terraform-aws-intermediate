variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID for the ALB"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR for ALB outbound traffic"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for the ALB"
  type        = list(string)
}

variable "common_tags" {
  description = "Common tags for AWS resources"
  type        = map(string)
}
