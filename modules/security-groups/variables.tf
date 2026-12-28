variable "name" {
  description = "Prefix for resource names."
  type        = string
}

variable "vpc_id" {
  description = "VPC the security groups belong to."
  type        = string
}

variable "listener_port" {
  description = "Port the ALB listens on (80 for HTTP)."
  type        = number
  default     = 80
}

variable "container_port" {
  description = "Port the container listens on."
  type        = number
}

variable "allowed_cidrs" {
  description = "IP ranges allowed to reach the ALB."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}
