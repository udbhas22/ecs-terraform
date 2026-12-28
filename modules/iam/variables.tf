variable "name" {
  description = "Prefix for role names."
  type        = string
}

variable "task_role_policy_arns" {
  description = "Managed policy ARNs to attach to the task role, e.g. S3 read-only."
  type        = list(string)
  default     = []
}
