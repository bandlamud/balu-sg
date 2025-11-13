locals {
  coman_tags = {
    Project = var.project_name
    Environment = var.environment
    Terraform = true
  }
  coman_name_suffix = "${var.project_name}-${var.environment}"
}