locals {
  project_name = var.project_name
  environment  = var.environment
  aws_region   = var.aws_region

  common_tags = {
    Environment = local.environment
    ManagedBy   = "Terraform"
    Project     = local.project_name
  }
}
