output "vpc_id" {
  description = "ID of the VPC."
  value       = aws_vpc.this.id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets (for the load balancer)."
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "IDs of the private subnets (for the ECS tasks)."
  value       = aws_subnet.private[*].id
}

output "azs" {
  description = "Availability Zones used."
  value       = local.azs
}
