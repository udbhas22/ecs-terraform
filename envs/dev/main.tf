# -----------------------------------------------------------------------------
# Root module for the dev environment. It only wires modules together:
# each module's outputs become the next module's inputs.
# -----------------------------------------------------------------------------

locals {
  name = "${var.project}-${var.environment}" # e.g. "demo-dev"
}

module "network" {
  source = "../../modules/network"

  name               = local.name
  vpc_cidr           = var.vpc_cidr
  az_count           = 2
  enable_nat_gateway = var.enable_nat_gateway
  single_nat_gateway = true
}

module "security_groups" {
  source = "../../modules/security-groups"

  name           = local.name
  vpc_id         = module.network.vpc_id
  container_port = var.container_port
}

module "iam" {
  source = "../../modules/iam"

  name = local.name
}

module "alb" {
  source = "../../modules/alb"

  name              = local.name
  vpc_id            = module.network.vpc_id
  public_subnet_ids = module.network.public_subnet_ids
  security_group_id = module.security_groups.alb_security_group_id
  target_port       = var.container_port
  health_check_path = var.health_check_path
}

module "ecs_cluster" {
  source = "../../modules/ecs-cluster"

  name = local.name
}

module "web_service" {
  source = "../../modules/ecs-service"

  name         = "${local.name}-web"
  aws_region   = var.aws_region
  cluster_arn  = module.ecs_cluster.cluster_arn
  cluster_name = module.ecs_cluster.cluster_name

  execution_role_arn = module.iam.execution_role_arn
  task_role_arn      = module.iam.task_role_arn

  container_name  = "web"
  container_image = var.container_image
  container_port  = var.container_port
  cpu             = 256
  memory          = 512
  environment = {
    APP_ENV = var.environment
  }

  # With NAT: private subnets, no public IP. Without NAT: public subnets + public IP.
  subnet_ids        = var.enable_nat_gateway ? module.network.private_subnet_ids : module.network.public_subnet_ids
  assign_public_ip  = !var.enable_nat_gateway
  security_group_id = module.security_groups.ecs_security_group_id
  target_group_arn  = module.alb.target_group_arn

  desired_count = var.desired_count
  min_capacity  = var.min_capacity
  max_capacity  = var.max_capacity
  cpu_target    = 60

  # The target group must be attached to the ALB listener before the
  # service can use it, so wait for the whole alb module.
  depends_on = [module.alb]
}
