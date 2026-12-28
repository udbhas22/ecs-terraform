variable "name" {
  description = "Prefix for resource names (ALB and target group names max 32 chars)."
  type        = string
}

variable "vpc_id" {
  description = "VPC for the target group."
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnets the ALB is placed in (at least 2 AZs)."
  type        = list(string)
}

variable "security_group_id" {
  description = "Security group attached to the ALB."
  type        = string
}

variable "listener_port" {
  description = "Port the ALB listens on."
  type        = number
  default     = 80
}

variable "target_port" {
  description = "Port traffic is sent to on each task (the container port)."
  type        = number
}

variable "health_check_path" {
  description = "Path the ALB calls to decide if a task is healthy."
  type        = string
  default     = "/"
}
