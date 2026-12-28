# Where Terraform keeps its state file.
#
# Left commented out, state is saved locally as terraform.tfstate in this
# folder. That is fine while you learn alone.
#
# For a team, create an S3 bucket once (by hand), then uncomment this block
# and run `terraform init -migrate-state`. use_lockfile needs Terraform 1.10+.
#
# terraform {
#   backend "s3" {
#     bucket       = "my-terraform-state-123456789012"
#     key          = "ecs-demo/dev/terraform.tfstate"
#     region       = "us-east-1"
#     encrypt      = true
#     use_lockfile = true
#   }
# }
