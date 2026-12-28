variable "aws_region" {
  description = "AWS Region to deploy into."
  type        = string
  default     = "us-east-1"
}

variable "project" {
  description = "Short project name, used in resource names."
  type        = string
  default     = "demo"
}

variable "environment" {
  description = "Environment name: dev, staging, prod."
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "IP range for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "enable_nat_gateway" {
  description = "true = tasks in private subnets behind NAT. false = cheaper: tasks in public subnets with public IPs."
  type        = bool
  default     = true
}

variable "container_image" {
  description = "Container image to run."
  type        = string
  default     = "public.ecr.aws/nginx/nginx:latest"
}

variable "container_port" {
  description = "Port the container listens on."
  type        = number
  default     = 80
}

variable "health_check_path" {
  description = "Path the ALB checks on each task."
  type        = string
  default     = "/"
}

variable "desired_count" {
  description = "Tasks to run at start."
  type        = number
  default     = 2
}

variable "min_capacity" {
  description = "Auto scaling minimum."
  type        = number
  default     = 2
}

variable "max_capacity" {
  description = "Auto scaling maximum."
  type        = number
  default     = 4
}
