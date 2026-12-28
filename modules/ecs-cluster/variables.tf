variable "name" {
  description = "Prefix for the cluster name."
  type        = string
}

variable "container_insights" {
  description = "Turn on CloudWatch Container Insights (small extra cost)."
  type        = bool
  default     = false
}
