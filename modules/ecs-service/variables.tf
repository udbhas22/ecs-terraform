# --- Where it runs ----------------------------------------------------------
variable "name" {
  description = "Service name; also used for the task family and log group."
  type        = string
}

variable "aws_region" {
  description = "Region, used by the awslogs log driver."
  type        = string
}

variable "cluster_arn" {
  description = "ARN of the ECS cluster to run in."
  type        = string
}

variable "cluster_name" {
  description = "Name of the ECS cluster (auto scaling needs the name)."
  type        = string
}

# --- Roles ------------------------------------------------------------------
variable "execution_role_arn" {
  description = "Role ECS uses to pull the image and write logs."
  type        = string
}

variable "task_role_arn" {
  description = "Role your application code runs as."
  type        = string
  default     = null
}

# --- Container --------------------------------------------------------------
variable "container_name" {
  description = "Name of the container inside the task."
  type        = string
  default     = "web"
}

variable "container_image" {
  description = "Image URI, e.g. public.ecr.aws/nginx/nginx:latest or your ECR URI."
  type        = string
}

variable "container_port" {
  description = "Port the container listens on."
  type        = number
  default     = 80
}

variable "cpu" {
  description = "Task CPU units: 256 = 0.25 vCPU, 512 = 0.5 vCPU, 1024 = 1 vCPU."
  type        = number
  default     = 256
}

variable "memory" {
  description = "Task memory in MiB; must be a valid pair with cpu (256 -> 512-2048)."
  type        = number
  default     = 512
}

variable "cpu_architecture" {
  description = "X86_64 or ARM64. Must match how the image was built."
  type        = string
  default     = "X86_64"

  validation {
    condition     = contains(["X86_64", "ARM64"], var.cpu_architecture)
    error_message = "cpu_architecture must be X86_64 or ARM64."
  }
}

variable "environment" {
  description = "Plain environment variables for the container."
  type        = map(string)
  default     = {}
}

variable "log_retention_days" {
  description = "Days to keep container logs."
  type        = number
  default     = 7
}

# --- Networking and load balancing ------------------------------------------
variable "subnet_ids" {
  description = "Subnets the tasks run in."
  type        = list(string)
}

variable "security_group_id" {
  description = "Security group attached to each task."
  type        = string
}

variable "assign_public_ip" {
  description = "Give tasks a public IP. Only needed in public subnets with no NAT."
  type        = bool
  default     = false
}

variable "target_group_arn" {
  description = "ALB target group to register tasks in."
  type        = string
}

variable "health_check_grace_period" {
  description = "Seconds to ignore ALB health checks after a task starts."
  type        = number
  default     = 60
}

# --- Scaling ----------------------------------------------------------------
variable "desired_count" {
  description = "Number of tasks to start with."
  type        = number
  default     = 2
}

variable "enable_autoscaling" {
  description = "Create a CPU target-tracking scaling policy."
  type        = bool
  default     = true
}

variable "min_capacity" {
  description = "Fewest tasks auto scaling may run."
  type        = number
  default     = 2
}

variable "max_capacity" {
  description = "Most tasks auto scaling may run."
  type        = number
  default     = 4
}

variable "cpu_target" {
  description = "Average CPU % auto scaling aims for."
  type        = number
  default     = 60
}
