provider "aws" {
  region = var.aws_region

  # Added to every resource that supports tags, so you can find and cost them.
  default_tags {
    tags = {
      Project     = var.project
      Environment = var.environment
      ManagedBy   = "terraform"
    }
  }
}
