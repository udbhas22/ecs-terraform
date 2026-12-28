output "app_url" {
  description = "Open this in a browser once the tasks are healthy."
  value       = "http://${module.alb.alb_dns_name}"
}

output "cluster_name" {
  description = "ECS cluster name."
  value       = module.ecs_cluster.cluster_name
}

output "service_name" {
  description = "ECS service name."
  value       = module.web_service.service_name
}

output "log_group" {
  description = "Where container logs go."
  value       = module.web_service.log_group_name
}

output "vpc_id" {
  description = "VPC ID."
  value       = module.network.vpc_id
}
