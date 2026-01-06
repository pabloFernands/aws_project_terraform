locals {
  tags = {
    Project     = var.project_name_tag
    Environment = "Study"
    ManagedBy   = "Terraform"
  }
}